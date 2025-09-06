From: "rohan-datar" <rohan-datar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openldap
Date: Sat, 06 Sep 2025 05:59:47 +0000
Message-ID: <440594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440594
X-GitHub-Login: rohan-datar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

attempt to build `openldap`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/01h478nmkmilwfg90l2p3hpqc3yz4imz-openldap-2.6.9.drv' failed with exit code 2;
       last 30 log lines:
       > Using ldapsearch to check that provider slapd is running...
       > Using ldapadd to create the context prefix entry in the provider...
       > Starting consumer slapd on TCP/IP port 9014...
       > Using ldapsearch to check that consumer slapd is running...
       > Using ldapadd to populate the provider directory...
       > Waiting 7 seconds for syncrepl to receive changes...
       > Using ldapsearch to read all the entries from the provider...
       > Using ldapsearch to read all the entries from the consumer...
       > Filtering provider results...
       > Filtering consumer results...
       > Comparing retrieved entries from provider and consumer...
       > Stopping the provider, sleeping 10 seconds and restarting it...
       > Using ldapsearch to check that provider slapd is running...
       > Waiting 7 seconds for consumer to reconnect...
       > Using ldapmodify to modify provider directory...
       > Using ldappasswd to change some passwords...
       > Waiting 7 seconds for syncrepl to receive changes...
       > Using ldapsearch to read all the entries from the provider...
       > Using ldapsearch to read all the entries from the consumer...
       > Filtering provider results...
       > Filtering consumer results...
       > Comparing retrieved entries from provider and consumer...
       > test failed - provider and consumer databases differ
       > >>>>> 01:16:59 Failed   test018-syncreplication-persist for mdb after 85 seconds
       > (exit 1)
       > make[2]: *** [Makefile:319: mdb-yes] Error 1
       > make[2]: Leaving directory '/private/tmp/nix-build-openldap-2.6.9.drv-0/openldap-2.6.9/tests'
       > make[1]: *** [Makefile:286: test] Error 2
       > make[1]: Leaving directory '/private/tmp/nix-build-openldap-2.6.9.drv-0/openldap-2.6.9/tests'
       > make: *** [Makefile:297: test] Error 2
```

### Additional context

For some reason after updating my flake to the latest version of nixpkgs unstable, it tried to recompile basically everything on my system. After a ~12 hour build. This failed.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/4hm8lf740i8qvyg5pzdqfm0rpshwb7vn-source`

### Notify maintainers

@mweinelt
@dasJ 
@Conni2461 
@helsinki-Jo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/440594
