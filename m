From: "dunderrrrrr" <dunderrrrrr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openstackclient: create server fails with latest version
Date: Wed, 17 Jun 2026 09:35:10 +0000
Message-ID: <532596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532596
X-GitHub-Login: dunderrrrrr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Running latest openstack from nixpkgs stable fails when creating a server. Possibly due to a `osc-lib` version mismatch, regression from https://github.com/NixOS/nixpkgs/pull/522035.



### Steps to reproduce

```
$ openstack --version
openstack 10.0.0

$ openstack --debug server create test --image=debian-12-latest --flavor=xxx --network=xxx --security-group=xxx 2>&1 | grep -A 50 "Traceback"
Traceback (most recent call last):
  File "/nix/store/pzill5fczr7ym7w4jkk6d0720s3fi41f-python3.13-cliff-4.13.2/lib/python3.13/site-packages/cliff/app.py", line 455, in run_subcommand
    result = cmd.run(parsed_args)
  File "/nix/store/n0bp5akhr1lbyrz14znrpncl8klcrw7c-python3.13-osc-lib-4.6.0/lib/python3.13/site-packages/osc_lib/command/command.py", line 51, in run
    return super().run(parsed_args)
           ~~~~~~~~~~~^^^^^^^^^^^^^
  File "/nix/store/pzill5fczr7ym7w4jkk6d0720s3fi41f-python3.13-cliff-4.13.2/lib/python3.13/site-packages/cliff/display.py", line 161, in run
    column_names, data = self.take_action(parsed_args)
                         ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^
  File "/nix/store/vm9s53637jwj381dvg6hzzgyxvp8dmbp-python3.13-python-openstackclient-10.0.0/lib/python3.13/site-packages/openstackclient/compute/v2/server.py", line 1977, in take_action
    if self.app.client_manager.is_network_endpoint_enabled():
       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/vm9s53637jwj381dvg6hzzgyxvp8dmbp-python3.13-python-openstackclient-10.0.0/lib/python3.13/site-packages/openstackclient/common/clientmanager.py", line 160, in is_network_endpoint_enabled
    self.is_service_available(
    ~~~~~~~~~~~~~~~~~~~~~~~~~^
        'network', self.region_name, self.interface
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
TypeError: ClientManager.is_service_available() takes 2 positional arguments but 4 were given
clean_up CreateServer: ClientManager.is_service_available() takes 2 positional arguments but 4 were given
```

### Expected behaviour

Server is created.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Reverting to openstack version 9.0.0 fixes this issue.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.11 (Zokor), 26.11.20260610.9ae611a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/gw7fxaw8z5szcqlzyzcnrshzi60zj664-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/532596
