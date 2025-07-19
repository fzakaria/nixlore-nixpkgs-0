From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openldap (i686-pc-linux-gnu)
Date: Sat, 19 Jul 2025 17:39:18 +0000
Message-ID: <426717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426717
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

staging-next #425387

### Steps to reproduce

* Try building lutris
* It attempts to build openldap for **i686-pc-linux-gnu** as a dependency for its fhsenv

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
> >>>>> 00:00:14 Starting test008-concurrency for mdb...
       > running defines.sh
       > Running slapadd to build slapd database...
       > Starting slapd on TCP/IP port 9011...
       > Using ldapsearch to check that slapd is running...
       > SRCDIR ./testdata
       > DSTDIR /build/openldap-2.6.9/tests/testrun
       > pwd /build/openldap-2.6.9/tests
       > Using tester for concurrent server access...
       > no data files found.
       > slapd-tester failed (1)!
       > >>>>> 00:00:16 Failed   test008-concurrency for mdb after 2 seconds
       > (exit 1)
       > make[2]: *** [Makefile:319: mdb-yes] Error 1
       > make[2]: Leaving directory '/build/openldap-2.6.9/tests'
       > make[1]: *** [Makefile:286: test] Error 2
       > make[1]: Leaving directory '/build/openldap-2.6.9/tests'
       > make: *** [Makefile:297: test] Error 2

> >>>>> 00:04:53 Starting test049-sync-config for mdb...
       > running defines.sh
       > Starting provider slapd on TCP/IP port 9011...
       > Using ldapsearch to check that provider slapd is running...
       > Inserting syncprov overlay on provider...
       > ldapmodify failed for syncrepl config (49)!
       > >>>>> 00:04:54 Failed   test049-sync-config for mdb after 1 seconds
       > (exit 49)
       > make[2]: *** [Makefile:319: mdb-yes] Error 49
       > make[2]: Leaving directory '/build/openldap-2.6.9/tests'
       > make[1]: *** [Makefile:286: test] Error 2
       > make[1]: Leaving directory '/build/openldap-2.6.9/tests'
       > make: *** [Makefile:297: test] Error 2

> >>>>> 00:04:53 Starting test050-syncrepl-multiprovider for mdb...
       > running defines.sh
       > Initializing server configurations...
       > Starting server 1 on TCP/IP port 9011...
       > Using ldapsearch to check that server 1 is running...
       > Inserting syncprov overlay on server 1...
       > ldapmodify failed for syncrepl config (49)!
       > >>>>> 00:04:54 Failed   test050-syncrepl-multiprovider for mdb after 1 seconds
       > (exit 49)
       > make[2]: *** [Makefile:319: mdb-yes] Error 49
       > make[2]: Leaving directory '/build/openldap-2.6.9/tests'
       > make[1]: *** [Makefile:286: test] Error 2
       > make[1]: Leaving directory '/build/openldap-2.6.9/tests'
       > make: *** [Makefile:297: test] Error 2

> >>>>> 00:04:57 Starting test053-syncprov-glue for mdb...
       > running defines.sh
       > Initializing provider configurations...
       > Initializing provider2 configurations...
       > Starting provider slapd on TCP/IP port 9011...
       > Using ldapsearch to check that provider slapd is running...
       > Starting provider2 slapd on TCP/IP port 9012...
       > Using ldapsearch to check that provider slapd is running...
       > Starting consumer slapd on TCP/IP port 9013...
       > Using ldapsearch to check that consumer slapd is running...
       > Adding schema on ldap://localhost:9011/...
       > ldapadd failed for schema config (49)!
       > >>>>> 00:05:00 Failed   test053-syncprov-glue for mdb after 3 seconds
       > (exit 49)
       > make[2]: *** [Makefile:319: mdb-yes] Error 49
       > make[2]: Leaving directory '/build/openldap-2.6.9/tests'
       > make[1]: *** [Makefile:286: test] Error 2
       > make[1]: Leaving directory '/build/openldap-2.6.9/tests'
       > make: *** [Makefile:297: test] Error 2

> >>>>> 00:05:49 Starting test059-consumer-config for mdb...
       > running defines.sh
       > Starting provider slapd on TCP/IP port 9011...
       > Using ldapsearch to check that provider slapd is running...
       > Inserting syncprov overlay on provider...
       > ldapmodify failed for syncprov config (49)!
       > >>>>> 00:05:50 Failed   test059-consumer-config for mdb after 1 seconds
       > (exit 49)
       > make[2]: *** [Makefile:319: mdb-yes] Error 49
       > make[2]: Leaving directory '/build/openldap-2.6.9/tests'
       > make[1]: *** [Makefile:286: test] Error 2
       > make[1]: Leaving directory '/build/openldap-2.6.9/tests'
       > make: *** [Makefile:297: test] Error 2

> >>>>> 00:12:18 Starting test061-syncreplication-initiation for mdb...
       > Running defines.sh
       > Initializing server configurations
       > Starting provider slapd on ldap://localhost:9011/
       > Starting forward1 slapd on ldap://localhost:9013/
       > Starting consumer slapd on ldap://localhost:9012/
       > Adding schema on ldap://localhost:9011/
       > ldapadd failed (49)!
       > >>>>> 00:12:21 Failed   test061-syncreplication-initiation for mdb after 3 seconds
       > (exit 49)
       > make[2]: *** [Makefile:319: mdb-yes] Error 49
       > make[2]: Leaving directory '/build/openldap-2.6.9/tests'
       > make[1]: *** [Makefile:286: test] Error 2
       > make[1]: Leaving directory '/build/openldap-2.6.9/tests'
       > make: *** [Makefile:297: test] Error 2

> >>>>> 00:12:12 Starting test062-config-delete for mdb...
       > running defines.sh
       > Starting slapd on TCP/IP port 9011... /build/openldap-2.6.9/tests
       > Using ldapsearch to check that slapd is running...
       > Inserting syncprov overlay ...
       > ldapmodify failed for syncrepl config (49)!
       > >>>>> 00:12:13 Failed   test062-config-delete for mdb after 1 seconds
       > (exit 49)
       > make[2]: *** [Makefile:319: mdb-yes] Error 49
       > make[2]: Leaving directory '/build/openldap-2.6.9/tests'
       > make[1]: *** [Makefile:286: test] Error 2
       > make[1]: Leaving directory '/build/openldap-2.6.9/tests'
       > make: *** [Makefile:297: test] Error 2
```

### Additional context

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0-rc5, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source`

### Notify maintainers

@mweinelt @dasJ @Conni2461 @helsinki-Jo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/426717
