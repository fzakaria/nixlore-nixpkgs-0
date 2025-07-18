From: "rajil" <rajil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fw-fanctrl: Fails to start
Date: Fri, 18 Jul 2025 04:30:14 +0000
Message-ID: <426282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426282
X-GitHub-Login: rajil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I get an error on fw-13 AI 300 AMD laptop,
```
Jul 17 23:24:08 lappy systemd[1]: Started Framework Fan Controller.
Jul 17 23:24:08 lappy fw-fanctrl[2252]: Traceback (most recent call last):
Jul 17 23:24:08 lappy fw-fanctrl[2252]:   File "/nix/store/658zhzw013ld76y1y5hcc8k33ly6xjdq-python3.13-fw-fanctrl-1.0.3/bin/.fw-fanctrl-wrapped", line 9, in <module>
Jul 17 23:24:08 lappy fw-fanctrl[2252]:     sys.exit(main())
Jul 17 23:24:08 lappy fw-fanctrl[2252]:              ~~~~^^
Jul 17 23:24:08 lappy fw-fanctrl[2252]:   File "/nix/store/658zhzw013ld76y1y5hcc8k33ly6xjdq-python3.13-fw-fanctrl-1.0.3/lib/python3.13/site-packages/fw_fanctrl/__main__.py", line 30, i>
Jul 17 23:24:08 lappy fw-fanctrl[2252]:     fan = FanController(
Jul 17 23:24:08 lappy fw-fanctrl[2252]:         hardware_controller=hardware_controller,
Jul 17 23:24:08 lappy fw-fanctrl[2252]:     ...<3 lines>...
Jul 17 23:24:08 lappy fw-fanctrl[2252]:         output_format=getattr(args, "output_format", None),
Jul 17 23:24:08 lappy fw-fanctrl[2252]:     )
Jul 17 23:24:08 lappy fw-fanctrl[2252]:   File "/nix/store/658zhzw013ld76y1y5hcc8k33ly6xjdq-python3.13-fw-fanctrl-1.0.3/lib/python3.13/site-packages/fw_fanctrl/FanController.py", line >
Jul 17 23:24:08 lappy fw-fanctrl[2252]:     self.configuration = Configuration(config_path)
Jul 17 23:24:08 lappy fw-fanctrl[2252]:                          ~~~~~~~~~~~~~^^^^^^^^^^^^^
Jul 17 23:24:08 lappy fw-fanctrl[2252]:   File "/nix/store/658zhzw013ld76y1y5hcc8k33ly6xjdq-python3.13-fw-fanctrl-1.0.3/lib/python3.13/site-packages/fw_fanctrl/Configuration.py", line >
Jul 17 23:24:08 lappy fw-fanctrl[2252]:     self.reload()
Jul 17 23:24:08 lappy fw-fanctrl[2252]:     ~~~~~~~~~~~^^
Jul 17 23:24:08 lappy fw-fanctrl[2252]:   File "/nix/store/658zhzw013ld76y1y5hcc8k33ly6xjdq-python3.13-fw-fanctrl-1.0.3/lib/python3.13/site-packages/fw_fanctrl/Configuration.py", line >
Jul 17 23:24:08 lappy fw-fanctrl[2252]:     self.data = self.parse(raw_config)
Jul 17 23:24:08 lappy fw-fanctrl[2252]:                 ~~~~~~~~~~^^^^^^^^^^^^
Jul 17 23:24:08 lappy fw-fanctrl[2252]:   File "/nix/store/658zhzw013ld76y1y5hcc8k33ly6xjdq-python3.13-fw-fanctrl-1.0.3/lib/python3.13/site-packages/fw_fanctrl/Configuration.py", line >
Jul 17 23:24:08 lappy fw-fanctrl[2252]:     jsonschema.Draft202012Validator(json.load(VALIDATION_SCHEMA_PATH.open("r"))).validate(config)
Jul 17 23:24:08 lappy fw-fanctrl[2252]:     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^
Jul 17 23:24:08 lappy fw-fanctrl[2252]:   File "/nix/store/nfgsqs0wkhwhl2q606ggwqvnygar51vm-python3.13-jsonschema-4.23.0/lib/python3.13/site-packages/jsonschema/validators.py", line 45>
Jul 17 23:24:08 lappy fw-fanctrl[2252]:     raise error
Jul 17 23:24:08 lappy fw-fanctrl[2252]: jsonschema.exceptions.ValidationError: None is not of type 'object'
Jul 17 23:24:08 lappy fw-fanctrl[2252]: Failed validating 'type' in schema['properties']['strategies']:
Jul 17 23:24:08 lappy fw-fanctrl[2252]:     {'description': 'A collection of named fan control strategies.',
Jul 17 23:24:08 lappy fw-fanctrl[2252]:      'type': 'object',
Jul 17 23:24:08 lappy fw-fanctrl[2252]:      'minProperties': 1,
Jul 17 23:24:08 lappy fw-fanctrl[2252]:      'additionalProperties': {'$ref': '#/$defs/strategy'},
Jul 17 23:24:08 lappy fw-fanctrl[2252]:      'propertyNames': {'$ref': '#/$defs/strategyKey'}}
Jul 17 23:24:08 lappy fw-fanctrl[2252]: On instance['strategies']:
Jul 17 23:24:08 lappy fw-fanctrl[2252]:     None
Jul 17 23:24:08 lappy systemd[1]: fw-fanctrl.service: Main process exited, code=exited, status=1/FAILURE
Jul 17 23:24:08 lappy ectool[2273]: Automatic fan control is now on for all fans.
Jul 17 23:24:08 lappy systemd[1]: fw-fanctrl.service: Failed with result 'exit-code'.
Jul 17 23:24:09 lappy systemd[1]: fw-fanctrl.service: Scheduled restart job, restart counter is at 5.
Jul 17 23:24:09 lappy systemd[1]: fw-fanctrl.service: Start request repeated too quickly.
Jul 17 23:24:09 lappy systemd[1]: fw-fanctrl.service: Failed with result 'exit-code'.
Jul 17 23:24:09 lappy systemd[1]: Failed to start Framework Fan Controller.
```
### Steps to reproduce

I set the following,
```
hardware.fw-fanctrl.enable = true;
```
### Expected behaviour

Should start

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.6, NixOS, 25.11 (Xantusia), 25.11.20250714.62e0f05`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source`
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/426282
