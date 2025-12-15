From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [staging] Build failure: python3.pkgs.beautifulsoup4
Date: Mon, 15 Dec 2025 08:46:25 +0000
Message-ID: <470964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470964
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix build nixpkgs/dc05cdb0ced63fee5124d22a5cc43a0eab3a23bb#python3.pkgs.beautifulsoup4`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: builder for '/nix/store/gimjnbf6gya35zsidan25zw6wqcyjmwj-python3.13-beautifulsoup4-4.13.4.drv' failed with exit code 1;                               
       last 25 log lines:                                                                                                                                    
       >                                                                                                                                                     
       >     def handle_charref(self, name: str) -> None:                                                                                                    
       >         """Handle a numeric character reference by converting it to the                                                                             
       >         corresponding Unicode character and treating it as textual                                                                                  
       >         data.                                                                                                                                       
       >                                                                                                                                                     
       >         :param name: Character number, possibly in hexadecimal.                                                                                     
       >         """                                                                                                                                         
       >         # TODO: This was originally a workaround for a bug in                                                                                       
       >         # HTMLParser. (http://bugs.python.org/issue13633) The bug has                                                                               
       >         # been fixed, but removing this code still makes some                                                                                       
       >         # Beautiful Soup tests fail. This needs investigation.                                                                                      
       >         if name.startswith("x"):                                                                                                                    
       >             real_name = int(name.lstrip("x"), 16)                                                                                                   
       >         elif name.startswith("X"):                                                                                                                  
       >             real_name = int(name.lstrip("X"), 16)                                                                                                   
       >         else:                                                                                                                                       
       > >           real_name = int(name)                                                                                                                   
       >                         ^^^^^^^^^                                                                                                                   
       > E           ValueError: invalid literal for int() with base 10: '2fontipt><!--</script><scriĐpt><┘┘┘┘╚┘┘┘┘┘┘┘pt><script<>!--</script6<\xa0<head/┬Xpe" charse/┬\x00ript>
<s\xa0■cript><!-pt><script<>!--</script6<\xa0<head/┬Xpe" charse/┬\x00ript><s\xa0■cript><!--</scri                                                                               
       >                                                                                                                                                                        
       > bs4/builder/_htmlparser.py:242: ValueError                                                                                                                             
       > =========================== short test summary info ============================                                                                                       
       > FAILED bs4/tests/test_fuzz.py::TestFuzz::test_deeply_nested_document_without_css[clusterfuzz-testcase-minimized-bs4_fuzzer-5984173902397440] - ValueError: invalid lite
ral for int() with base 10: '2fontipt><!--</script>...                                                                                                                          
       > ============ 1 failed, 842 passed, 7 skipped, 3 deselected in 1.02s ============
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 26.05 (Yarara), 26.05.20251204.835c620`
 - multi-user?: `yes`
 - sandbox: `yes`
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - version: `nix-env (Lix, like Nix) 2.95.0-pre20251203-dev_3fcfedc
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yuka/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/yuka/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/yuka/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yuka/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/a98jk522y8c45cx8yfa20nblkljnhaph-lix-2.95.0-pre20251203-dev_3fcfedc/share`
 - nixpkgs: `/nix/store/1l10zj1vfgmgdk2y257wqlj03ydh52vm-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/470964
