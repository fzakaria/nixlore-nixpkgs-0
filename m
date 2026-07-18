From: "shofel" <shofel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python-openstackclient: "openstack server create" fails with ClientManager.is_service_available() positional-args mismatch (osc-lib skew)
Date: Sat, 18 Jul 2026 09:40:39 +0000
Message-ID: <543175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543175
X-GitHub-Login: shofel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`openstack server create` from `nixpkgs#openstackclient` fails with:
```
ClientManager.is_service_available() takes 2 positional arguments but 4 were given
```
This is a **version skew inside the nixpkgs closure** between `python-openstackclient` and `osc-lib`. `python-openstackclient` **10.0.0** calls `ClientManager.is_service_available()` with three positional arguments, but the packaged `osc-lib` **4.6.0** only accepts one.

Only `server create` is affected. Auth and the service catalog are fine — `server list`, `flavor list`, `image list`, `keypair create`, `security group create` / `rule create`, and `catalog list` all succeed (rc=0). It is a client code-path bug, not an environment/credentials problem.

### Steps to reproduce

Against an OpenStack cloud (reproduced on OVHcloud Public Cloud, Keystone v3), with a valid `clouds.yaml`:
```console
$ nix run nixpkgs#openstackclient -- \
    --os-cloud <cloud> server create \
    --flavor <flavor> --image <image-id> --network <net> \
    --key-name <key> --security-group <sg> --wait <name>
...
ClientManager.is_service_available() takes 2 positional arguments but 4 were given
```
(`--wait` is not required to trigger it; the failure happens during endpoint-availability probing before the request is sent.)

### Root cause

**Call site** — `openstackclient/common/clientmanager.py` (python-openstackclient 10.0.0):
```python
self.is_service_available(
    'compute', self.region_name, self.interface
)
```
That is 3 positional args plus `self` = 4. The same 3-arg call is used for `network`, `block-storage`, `volume`, `volumev3`, `volumev2`, and `block-store`.

**Definition** — `osc_lib/clientmanager.py:245` (osc-lib 4.6.0):
```python
def is_service_available(self, service_type: str) -> bool | None:
```
That accepts only `self` + 1 positional = 2. Hence the `TypeError`.

Current osc-lib upstream (`master`) has the wider signature the client expects:
```python
def is_service_available(
    self,
    service_type: str,
    region_name: str | None = None,
    interface: str = 'public',
) -> bool | None:
```
So the osc-lib packaged at **4.6.0** predates the signature that `python-openstackclient` 10.0.0 relies on. Note `python-openstackclient` 10.0.0 declares `Requires-Dist: osc-lib>=4.6.0`, so the constraint is *nominally* satisfied by 4.6.0, yet the method it calls does not exist with the required arity at that version. The fix is to bump `osc-lib` in nixpkgs to a release whose `is_service_available` accepts `region_name` / `interface`.

### Expected behavior

`openstack server create` succeeds (or fails only for legitimate API reasons), like the other subcommands.

### Workaround

Creating the server through the **openstacksdk** library directly bypasses the CLI's `is_service_available` call entirely and works:
```python
import openstack
conn = openstack.connect(cloud="<cloud>")
conn.create_server(
    name="<name>",
    image="<image-id>",
    flavor="<flavor>",
    network="<net>",
    key_name="<key>",
    security_groups=["<sg>"],
    wait=True,
)
```
### Additional context

Verified versions in the `nixpkgs#openstackclient` closure (`nix path-info -r`):

| Component | Version |
|---|---|
| python-openstackclient | 10.0.0 |
| osc-lib | 4.6.0 |
| openstacksdk | 4.13.0 |
| CPython | 3.13.13 |

`nix run nixpkgs#openstackclient -- --version` → `openstack 10.0.0`.

### Notify maintainers

### Metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.18.35, NixOS, 26.11 (Zokor), 26.11.20260616.567a49d`
- channel: nixpkgs unstable (`26.11.20260616.567a49d`)

### Note

Related but distinct from #532596, which was an osc-lib source-**hash** inconsistency plus `cryptography` load errors on python3.14 (there `server create` actually succeeded). That was closed by #534202 / #534192, which only corrected the osc-lib fetch hash — not this `is_service_available` signature mismatch.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/543175
