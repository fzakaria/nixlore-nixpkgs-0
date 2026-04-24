From: "kagurazaka-ayano" <kagurazaka-ayano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gitFull
Date: Fri, 24 Apr 2026 23:38:32 +0000
Message-ID: <513227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513227
X-GitHub-Login: kagurazaka-ayano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

[gitFull](https://search.nixos.org/packages?channel=25.11&include_modular_service_options=1&include_nixos_options=1&query=gitfull) contains aprutil as a transient dependency. When including gitFull in configuration the generation failed to build

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/326978482

### Relevant log output

```console
error: Cannot build '/nix/store/g2rd4fxwsziaawbk2zg98lcaxlsj4qb6-apr-util-1.6.3.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/cq7iffsnasf1szvkla7d7p1vmyawjgr6-apr-util-1.6.3-dev
         /nix/store/k2b0y64zkw0qxnlf291wmabganm4lafy-apr-util-1.6.3
       Last 25 log lines:
       >   132 | duppair(pag, key)
       >       |         ^
       > dbm/sdbm/sdbm_pair.c:132:14: error: unknown type name 'key'
       >   132 | duppair(pag, key)
       >       |              ^
       > dbm/sdbm/sdbm_pair.c:132:18: error: expected ';' after top level declarator
       >   132 | duppair(pag, key)
       >       |                  ^
       >       |                  ;
       > dbm/sdbm/sdbm_pair.c:135:1: error: expected identifier or '('
       >   135 | {
       >       | ^
       > dbm/sdbm/sdbm_pair.c:141:9: error: unknown type name 'pag'
       >   141 | getnkey(pag, num)
       >       |         ^
       > dbm/sdbm/sdbm_pair.c:141:14: error: unknown type name 'num'; did you mean 'enum'?
       >   141 | getnkey(pag, num)
       >       |              ^~~
       >       |              enum
       > fatal error: too many errors emitted, stopping now [-ferror-limit=]
       > 20 errors generated.
       > make[1]: *** [/nix/var/nix/builds/nix-36465-1457862071/apr-util-1.6.3/build/rules.mk:207: dbm/sdbm/sdbm_pair.lo] Error 1
       > make[1]: *** Waiting for unfinished jobs....
       > make[1]: Leaving directory '/nix/var/nix/builds/nix-36465-1457862071/apr-util-1.6.3'
       > make: *** [/nix/var/nix/builds/nix-36465-1457862071/apr-util-1.6.3/build/rules.mk:119: all-recursive] Error 1
       For full logs, run:
         nix log /nix/store/g2rd4fxwsziaawbk2zg98lcaxlsj4qb6-apr-util-1.6.3.drv
error: Cannot build '/nix/store/c7axqngfwiv2cb99mnx552pc2gjpmyxm-serf-1.3.10.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xjxwz2nvfzhwxz8003f93jmyxzd8ml66-serf-1.3.10
error: Cannot build '/nix/store/pfp42f93hjw8sp0dw9wqnah0yvpsnx22-subversion-client-1.14.5.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9nriy80fmyj6f7dfypmngr4gqlqmw09i-subversion-client-1.14.5-man
         /nix/store/p0xqh700h5apsh8nanilvilbzr7fmxns-subversion-client-1.14.5-dev
         /nix/store/v579dwxgy3w7xkh3ywkb4h5bxmffi50f-subversion-client-1.14.5
error: Build failed due to failed dependency
error: Cannot build '/nix/store/6igi901ldkrsldqais882qb0x73k9zhw-git-with-svn-2.53.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/24ylnb2kj0b3ws9ss8hih8b7ismzis58-git-with-svn-2.53.0
         /nix/store/8brjhw2w0acp518scw556bblrnhw8m34-git-with-svn-2.53.0-doc
error: Build failed due to failed dependency
error: Cannot build '/nix/store/l2vipr2k3aa0j9z0z8k1fl36vf10dl46-home-manager-applications.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/36s0zc08zykh1zx3nmvipawxhprql73k-home-manager-applications
error: Cannot build '/nix/store/ccimwzxhidp8wfk64w1fxinffpykprbd-home-manager-fonts.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3ky8cs6pxkqr7af8l51qsi569mg9wicf-home-manager-fonts
error: Cannot build '/nix/store/s7pqc9hx6abcs27h0fixj3ar2dmvm9m1-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/51jr3dwxly79zv63ai5shl1zmn4pcxya-home-manager-path
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Cannot build '/nix/store/bl69024sx3x16b1nz3i98gv2h8fzdz7p-activation-script.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/j7ddnaczpqz3x8hwy3y8bmzlw982yy1g-activation-script
error: Cannot build '/nix/store/9k94h3lsamv64k4smhdgrllq4ngwh2ai-hm_LibraryFonts.homemanagerfontsv
ersion.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/pkbaxm8ak2gada34ixv99wmmmawy91rf-hm_LibraryFonts.homemanagerfontsversion
error: Cannot build '/nix/store/s0ibzqbbnmlgcd0i1x0gqbck9gck5vbq-home-manager-files.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/pzxy9cxjcjasbh9bzzj97d1ih9aws7lr-home-manager-files
error: Cannot build '/nix/store/yadvdf3yxfag4rc3iiw9v82bavglrpnc-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ydf5ssvi4f0rgn94hihqz5sg7flld1p7-home-manager-generation
error: Cannot build '/nix/store/0sv0k71n58rv9ngds46k8m8m4g7m1ykf-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mixcrnhdmds77srvwf8ixyp5nb0a261h-user-environment
error: Build failed due to failed dependency
error: Build failed due to failed dependency
```

### Additional context

This appears to be caused by a transient dep (aprutil). It fails to build in [this](https://hydra.nixos.org/build/326952752) hydra job.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.6+1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/kn3m407mn5p4dyjb96z12daanqjaqmzc-source`

### Notify maintainers

@wmertens @kashw2 @me-and @philiptaron @zivarah @balsoft @infinisil @pyrox0

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513227
