From: "aarontrom" <aarontrom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nitrokey-app2: AttributeError: 'NK3' object has no attribute 'device' and firmware update not possible of Nitrokey 3
Date: Fri, 06 Nov 2026 12:06:14 +0000
Message-ID: <583987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583987
X-GitHub-Login: aarontrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Hi,

I tried to set a pin to a Nitrokey 3 via `nitrokey-app2` which is in version `2.5.2`. When clicking on `Settings` -> `FIDO2` and then `Pin Change` or `Factory Reset`, I get the error message: `AttributeError: 'NK3' object has no attribute 'device'`.

I realized that the current version of `nitrokey-app2` is [2.7.1](https://github.com/Nitrokey/nitrokey-app2/releases/tag/v2.7.1). So maybe the package needs to be updated to the latest version?

Also I would like to point to the problem that it is not possible to update the Nitrokey 3 to the latest firmware as this also seems to not work with the current `nitrokey-app2` version.

The error message says there: `SPSDK: Unable to open device (0x20A0, 0x42DD)path=b'1-4`

### Steps to reproduce

* insert nitrokey 3
* open `nitrokey-app2`
* click on `Settings`
* click on `FIDO2` and then `Pin Change` or `Factory Reset`
* error message appears

### firmware update issue
* click on `Check for Update`
* confirm update
* error message appears

### Minimal reproducer
```nix

```
### Expected behaviour

I would expect the `nitrokey-app2` to be able to set/change the pin of a Nitrokey 3.

And I would expect the firmware update to function correctly.

### Screenshots

### nitrokey-app2 issue:
https://github.com/user-attachments/assets/3ef140cb-64c4-4248-9463-75345d5c1aca

https://github.com/user-attachments/assets/ab112cb4-7b8b-4bc3-a5f7-b344506739df

https://github.com/user-attachments/assets/4a86716b-ef48-4ec5-9c56-424db967a897

### Updating firmware issue:

https://github.com/user-attachments/assets/0229e30b-dcd2-441f-93b5-66c34fdaefeb

### Relevant log output
```console
532        INFO nitrokeyapp.logger Timestamp: 2026-11-04 11:08:22.165903
532        INFO nitrokeyapp.logger OS: uname_result(system='Linux', node='USER', release='6.18.57', version='#1-NixOS SMP PREEMPT_DYNAMIC @1792058300', machine='x86_64')
533        INFO nitrokeyapp.logger Python version: 3.14.8
534        INFO nitrokeyapp.logger nitrokeyapp version: 2.5.2
535        INFO nitrokeyapp.logger nitrokey version: 0.5.0
535        INFO nitrokeyapp.logger cryptography version: 50.0.2
536        INFO nitrokeyapp.logger ecdsa version: n/a
536        INFO nitrokeyapp.logger fido2 version: 2.2.1
735       DEBUG nitrokey.trussed._bootloader.lpc55 Found 0 Nitrokey 3 LPC55 bootloader(s)
788       DEBUG fido2.hid.linux Failed opening device /dev/hidraw1
Traceback (most recent call last):
  File "/nix/store/m5ij3fm3h4k2v7y27lq1r24mfq1m6qql-python3.14-fido2-2.2.1/lib/python3.14/site-packages/fido2/hid/linux.py", line 96, in list_descriptors
    devices.append(get_descriptor(hidraw))
                   ~~~~~~~~~~~~~~^^^^^^^^
  File "/nix/store/m5ij3fm3h4k2v7y27lq1r24mfq1m6qql-python3.14-fido2-2.2.1/lib/python3.14/site-packages/fido2/hid/linux.py", line 53, in get_descriptor
    with open(path, "rb") as f:
         ~~~~^^^^^^^^^^^^
PermissionError: [Errno 13] Keine Berechtigung: '/dev/hidraw1'
790       DEBUG nitrokey.trussed._connection.ctaphid Found 1 CTAPHID device(s) with VID:PID 20a0:42b2
901       DEBUG nitrokey.trussed._device./dev/hidraw0 Opening ctaphid device
901       DEBUG nitrokey.trussed._device./dev/hidraw0 Executing admin command STATUS
902       DEBUG nitrokey.trussed._connection.ctaphid./dev/hidraw0 Sending CTAPHID command 72 (data: 1 bytes)
910       DEBUG nitrokey.trussed._connection.ctaphid./dev/hidraw0 Received CTAPHID response for 72 (data: 5 bytes)
911       DEBUG nitrokey.trussed._device./dev/hidraw0 Device status: Status(init_status=<InitStatus: 0>, ifs_blocks=50, efs_blocks=478, variant=<Variant.LPC55: 1>, model=None, revision=None)
920       DEBUG nitrokey.trussed._connection.ctaphid Found 0 CTAPHID device(s) with VID:PID 20a0:42f3
920       DEBUG nitrokey.trussed._device./dev/hidraw0 Executing admin command UUID
920       DEBUG nitrokey.trussed._connection.ctaphid./dev/hidraw0 Sending CTAPHID command 62 (data: 0 bytes)
928       DEBUG nitrokey.trussed._connection.ctaphid./dev/hidraw0 Received CTAPHID response for 62 (data: 16 bytes)
928       DEBUG nitrokey.trussed._device./dev/hidraw0 Device UUID: RANDOMUUID
928        INFO nitrokeyapp.gui 1 nk3 device(s) connected:
928        INFO nitrokeyapp.gui device #1: DeviceData(path=/dev/hidraw0, is_bootloader=False, uuid=RANDOMUUID, status=None, version=None, updating=False)
935       DEBUG nitrokey.trussed._device./dev/hidraw0 Executing admin command VERSION
935       DEBUG nitrokey.trussed._connection.ctaphid./dev/hidraw0 Sending CTAPHID command 61 (data: 1 bytes)
940       DEBUG nitrokey.trussed._connection.ctaphid./dev/hidraw0 Received CTAPHID response for 61 (data: 5 bytes)
940       DEBUG nitrokey.trussed._device./dev/hidraw0 Device firmware version: v1.8.3
940       DEBUG nitrokey.trussed._device./dev/hidraw0 Executing admin command STATUS
940       DEBUG nitrokey.trussed._connection.ctaphid./dev/hidraw0 Sending CTAPHID command 72 (data: 1 bytes)
948       DEBUG nitrokey.trussed._connection.ctaphid./dev/hidraw0 Received CTAPHID response for 72 (data: 5 bytes)
948       DEBUG nitrokey.trussed._device./dev/hidraw0 Device status: Status(init_status=<InitStatus: 0>, ifs_blocks=50, efs_blocks=478, variant=<Variant.LPC55: 1>, model=None, revision=None)
4337      DEBUG nitrokey.trussed._connection.ctaphid Opening CTAPHID device at path /dev/hidraw0
4344      DEBUG nitrokey.trussed._device./dev/hidraw0 Opening ctaphid device
4344      DEBUG nitrokey.trussed._device./dev/hidraw0 Executing admin command STATUS
4344      DEBUG nitrokey.trussed._connection.ctaphid./dev/hidraw0 Sending CTAPHID command 72 (data: 1 bytes)
4352      DEBUG nitrokey.trussed._connection.ctaphid./dev/hidraw0 Received CTAPHID response for 72 (data: 5 bytes)
4352      DEBUG nitrokey.trussed._device./dev/hidraw0 Device status: Status(init_status=<InitStatus: 0>, ifs_blocks=50, efs_blocks=478, variant=<Variant.LPC55: 1>, model=None, revision=None)
4353       INFO nitrokey.nk3.secrets_app Sending CCIDInstruction.Select (data: 12 bytes)
4353      DEBUG nitrokey.trussed._connection.ctaphid./dev/hidraw0 Sending CTAPHID command 70 (data: 12 bytes)
4372      DEBUG nitrokey.trussed._connection.ctaphid./dev/hidraw0 Received CTAPHID response for 70 (data: 23 bytes)
4372       INFO nitrokey.nk3.secrets_app Received [9000] (data: 21 bytes)
4372       INFO nitrokey.nk3.secrets_app TLV-decoding of data successful
4372      DEBUG nitrokey.trussed._device./dev/hidraw0 Closing device
4372      DEBUG nitrokey.trussed._connection.ctaphid./dev/hidraw0 Closing CTAPHID connection
4393      DEBUG nitrokey.trussed._connection.ctaphid Opening CTAPHID device at path /dev/hidraw0
4400      DEBUG nitrokey.trussed._device./dev/hidraw0 Opening ctaphid device
4400      DEBUG nitrokey.trussed._device./dev/hidraw0 Executing admin command STATUS
4400      DEBUG nitrokey.trussed._connection.ctaphid./dev/hidraw0 Sending CTAPHID command 72 (data: 1 bytes)
4408      DEBUG nitrokey.trussed._connection.ctaphid./dev/hidraw0 Received CTAPHID response for 72 (data: 5 bytes)
4408      DEBUG nitrokey.trussed._device./dev/hidraw0 Device status: Status(init_status=<InitStatus: 0>, ifs_blocks=50, efs_blocks=478, variant=<Variant.LPC55: 1>, model=None, revision=None)
4408       INFO nitrokey.nk3.secrets_app Sending Instruction.List (data: 6 bytes)
4408      DEBUG nitrokey.trussed._connection.ctaphid./dev/hidraw0 Sending CTAPHID command 70 (data: 6 bytes)
4416      DEBUG nitrokey.trussed._connection.ctaphid./dev/hidraw0 Received CTAPHID response for 70 (data: 2 bytes)
4416       INFO nitrokey.nk3.secrets_app Received [9000] (data: 0 bytes)
4416      DEBUG nitrokey.trussed._device./dev/hidraw0 Closing device
4416      DEBUG nitrokey.trussed._connection.ctaphid./dev/hidraw0 Closing CTAPHID connection
9793      DEBUG nitrokey.trussed._connection.ctaphid Opening CTAPHID device at path /dev/hidraw0
9801      DEBUG nitrokey.trussed._device./dev/hidraw0 Opening ctaphid device
9801      DEBUG nitrokey.trussed._device./dev/hidraw0 Executing admin command STATUS
9801      DEBUG nitrokey.trussed._connection.ctaphid./dev/hidraw0 Sending CTAPHID command 72 (data: 1 bytes)
9809      DEBUG nitrokey.trussed._connection.ctaphid./dev/hidraw0 Received CTAPHID response for 72 (data: 5 bytes)
9809      DEBUG nitrokey.trussed._device./dev/hidraw0 Device status: Status(init_status=<InitStatus: 0>, ifs_blocks=50, efs_blocks=478, variant=<Variant.LPC55: 1>, model=None, revision=None)
9809      DEBUG nitrokey.trussed._device./dev/hidraw0 Closing device
9809      DEBUG nitrokey.trussed._connection.ctaphid./dev/hidraw0 Closing CTAPHID connection
9823      ERROR nitrokeyapp.gui Unhandled exception
Traceback (most recent call last):
  File "/nix/store/r6pbrspbv523hq7g0jpap5fidvx89mdc-nitrokey-app2-2.5.2/lib/python3.14/site-packages/nitrokeyapp/settings_tab/worker.py", line 218, in fido_status
    self.run(job)
    ~~~~~~~~^^^^^
  File "/nix/store/r6pbrspbv523hq7g0jpap5fidvx89mdc-nitrokey-app2-2.5.2/lib/python3.14/site-packages/nitrokeyapp/worker.py", line 64, in run
    job.run()
    ~~~~~~~^^
  File "/nix/store/r6pbrspbv523hq7g0jpap5fidvx89mdc-nitrokey-app2-2.5.2/lib/python3.14/site-packages/nitrokeyapp/settings_tab/worker.py", line 29, in run
    ctap2 = Ctap2(device.device)
                  ^^^^^^^^^^^^^
AttributeError: 'NK3' object has no attribute 'device'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.60, NixOS, 26.11 (Zokor), 26.11.20261103.1d06008`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `""`
 - nixpkgs: `/nix/store/p7yx739q7ips4f9a1a26k509id1kd85i-source`

### Notify maintainers

@999eagle
@panicgh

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
GitHub: https://github.com/NixOS/nixpkgs/issues/583987
