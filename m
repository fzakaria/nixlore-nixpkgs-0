From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python-ldap
Date: Fri, 23 Oct 2026 04:23:19 +0000
Message-ID: <577657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577657
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix build github:nixos/nixpkgs/f324bcfb496deb48d1cb1e679b87f82037e0b72f#python3Packages.python-ldap

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/349583480

### Relevant log output
```console
=================================== FAILURES ===================================
______________ TestLdapCExtension.test_simple_bind_fileno_invalid ______________

self = <Tests.t_cext.TestLdapCExtension testMethod=test_simple_bind_fileno_invalid>

    @requires_init_fd()
    def test_simple_bind_fileno_invalid(self):
        fd = os.open(os.devnull, os.O_RDWR)
        l = _ldap.initialize_fd(fd, self.server.ldap_uri)
        with self.assertRaises(_ldap.SERVER_DOWN):
>           self._bind_conn(l)

Tests/t_cext.py:253: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

    def _bind_conn(self, l):
        # Perform a simple bind
        l.set_option(_ldap.OPT_PROTOCOL_VERSION, _ldap.VERSION3)
        m = l.simple_bind(self.server.root_dn, self.server.root_pw)
>       result, pmsg, msgid, ctrls = l.result4(m, _ldap.MSG_ONE, self.timeout)
                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       ldap.SUCCESS: {'result': 0, 'desc': 'Success', 'ctrls': []}

Tests/t_cext.py:115: SUCCESS
=========================== short test summary info ============================
FAILED Tests/t_cext.py::TestLdapCExtension::test_simple_bind_fileno_invalid - ldap.SUCCESS: {'result': 0, 'desc': 'Success', 'ctrls': []}
====== 1 failed, 260 passed, 1 skipped, 1 deselected, 1 xfailed in 31.83s ======
```
### Additional context

only fails on `aarch64-darwin`. `x86_64-linux` and `aarch64-linux` build without issues

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.7.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/czb28i7a1wgf8bhd94yrv6ljlmqv8c03-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/577657
