From: "VladimirMarko" <VladimirMarko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/syncthing: `services.syncthing.settings.defaults.*` is silently ignored because the module targets a non-existent REST endpoint
Date: Sat, 06 Jun 2026 18:04:27 +0000
Message-ID: <528889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528889
X-GitHub-Login: VladimirMarko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The Syncthing NixOS module treats arbitrary top-level entries under `services.syncthing.settings` as REST configuration subresources and updates them using:
```nix
curl -X PUT -d <json> /rest/config/${subOption}
```
For example
```nix
services.syncthing.settings.defaults.folder.path = "~/syncthing";
```
causes the module to issue:
```http
PUT /rest/config/defaults
{
  "folder": {
    "path": "~/syncthing"
  }
}
```
However, Syncthing's documented REST API does not provide a `/rest/config/defaults` endpoint. Instead, it provides:

* `GET|PUT|PATCH /rest/config/defaults/folder`
* `GET|PUT|PATCH /rest/config/defaults/device`
* `GET|PUT /rest/config/defaults/ignores`

See: https://docs.syncthing.net/rest/config.html

As a result, configuration such as
```nix
services.syncthing.settings.defaults.folder.path = "~/syncthing";
```
has no effect.

### Steps to reproduce
```nix
services.syncthing = {
  enable = true;

  settings.defaults.folder.path = "~/syncthing";
};
```
Rebuild & switch.

Now, in the Syncthing web UI (http://localhost:8384/), observe that the "Folder Defaults" "Folder Path" is unchanged (= empty string).

(Viewable under: Actions -> Settings -> Edit Folder Defaults -> Folder Path)

Alternatively, you can check `~/.config/syncthing/config.xml` to see that the XPath `/configuration/defaults/folder/@path` is empty.

### Expected behaviour

One of:

1. The module should support declarative management of Syncthing defaults by interacting with the documented endpoints (`/rest/config/defaults/folder`, `/rest/config/defaults/device`, etc.), preferably using PATCH semantics for partial configuration.

2. If this is intentionally unsupported, the module should reject `settings.defaults` with a clear evaluation-time error instead of silently generating ineffective API calls.

### Screenshots

Where the value `~/syncthing` should be present, if `services.syncthing.settings.defaults.folder.path = "~/syncthing";` worked:
https://github.com/user-attachments/assets/309d26de-b3a5-4443-b385-97aadb11998a

### Relevant log output
```console

```
### Additional context

The current implementation appears to assume that every top-level key in `services.syncthing.settings` corresponds to a valid `/rest/config/<key>` endpoint. This is not true for `defaults`.

Furthermore, Syncthing documents that:

* `PUT /rest/config/defaults/folder` replaces the entire defaults object.
* `PATCH /rest/config/defaults/folder` performs a partial update.

This suggests that even if support is added, a simple translation from freeform Nix attributes to `PUT` requests may not provide the expected declarative behavior.

Related to #428808, which documents that `services.syncthing.settings` is applied via naive `PUT /rest/config/<subOption>` calls, causing entire sub-config objects (e.g. `gui`) to be replaced rather than merged, leading to unintended loss of configuration.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.11 (Zokor), 26.11.20260531.331800d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/3a2vdn5i7vd2wl654xs8nb52jf1v6cbh-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/528889
