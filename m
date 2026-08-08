From: "flaviut" <flaviut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: chipsec
Date: Sat, 08 Aug 2026 14:05:04 +0000
Message-ID: <550494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550494
X-GitHub-Login: flaviut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

build chipsec from nixpkgs

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/341139060

### Relevant log output
```console
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <LogRecord: CHIPSEC_LOGGER, 20, /build/source/chipsec/library/logger.py, 177, "
######################################...########################################################
[CHIPSEC] Version  : 1.13.20
[CHIPSEC] Arguments: cmos dump
">

    def getMessage(self):
        """
        Return the message for this LogRecord.
    
        Return the message for this LogRecord after merging any user-supplied
        arguments with the message.
        """
        msg = str(self.msg)
        if self.args:
>           msg = msg % self.args
                  ^^^^^^^^^^^^^^^
E           TypeError: not all arguments converted during string formatting

/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/logging/__init__.py:400: TypeError
___________________ TestACPIChipsecUtil.test_acpi_facp_list ____________________

self = <tests.utilcmd.acpi_cmd.test_acpi_cmd.TestACPIChipsecUtil testMethod=test_acpi_facp_list>

    def test_acpi_facp_list(self):
>       self._chipsec_util("acpi table FACP", mock_helper.DSDTParsingHelper)

tests/utilcmd/acpi_cmd/test_acpi_cmd.py:96: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
tests/software/util.py:64: in _chipsec_util
    err_code = util.main()
               ^^^^^^^^^^^
chipsec_util.py:153: in main
    print_banner(self.argv, get_version(), get_message())
chipsec/library/banner.py:52: in print_banner
    logger().log(chipsec_banner(arguments, version, message, custom_str))
chipsec/library/logger.py:177: in log
    self.chipsecLogger.log(level.value, text, color)
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/logging/__init__.py:1590: in log
    self._log(level, msg, args, **kwargs)
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/logging/__init__.py:1665: in _log
    self.handle(record)
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/logging/__init__.py:1681: in handle
    self.callHandlers(record)
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/logging/__init__.py:1737: in callHandlers
    hdlr.handle(record)
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/logging/__init__.py:1027: in handle
    self.emit(record)
/nix/store/qlw157v4jw1k1w4c7a041lxz7w0ajxx7-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/logging.py:399: in emit
    super().emit(record)
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/logging/__init__.py:1159: in emit
    self.handleError(record)
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/logging/__init__.py:1151: in emit
    msg = self.format(record)
          ^^^^^^^^^^^^^^^^^^^
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/logging/__init__.py:999: in format
    return fmt.format(record)
           ^^^^^^^^^^^^^^^^^^
/nix/store/qlw157v4jw1k1w4c7a041lxz7w0ajxx7-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/logging.py:137: in format
    return super().format(record)
           ^^^^^^^^^^^^^^^^^^^^^^
/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/logging/__init__.py:712: in format
    record.message = record.getMessage()
                     ^^^^^^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <LogRecord: CHIPSEC_LOGGER, 20, /build/source/chipsec/library/logger.py, 177, "
######################################...##################################################
[CHIPSEC] Version  : 1.13.20
[CHIPSEC] Arguments: acpi table FACP
">

    def getMessage(self):
        """
        Return the message for this LogRecord.
    
        Return the message for this LogRecord after merging any user-supplied
        arguments with the message.
        """
        msg = str(self.msg)
        if self.args:
>           msg = msg % self.args
                  ^^^^^^^^^^^^^^^
E           TypeError: not all arguments converted during string formatting

/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/logging/__init__.py:400: TypeError
=========================== short test summary info ============================
FAILED tests/software/test_cmos.py::TestCMOSChipsecUtil::test_cmos_dump - TypeError: not all arguments converted during string formatting
FAILED tests/utilcmd/acpi_cmd/test_acpi_cmd.py::TestACPIChipsecUtil::test_acpi_facp_list - TypeError: not all arguments converted during string formatting
================== 2 failed, 289 passed, 6 skipped in 44.28s ===================
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11.20260801.a5cbcfe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.21.9) 2.34.8`
 - nixpkgs: `/nix/store/aiapnjc6w07cz0jxy8s3j8cg1vfh1k8b-source`

### Notify maintainers

@JohnAZoidberg @erdnaxe @staslyakhov

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/550494
