From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: evolution-ews
Date: Fri, 14 Nov 2025 15:15:34 +0000
Message-ID: <461607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461607
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix build 'nixpkgs#evolution-ews'`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/313146151

### Relevant log output

```console
[ 45%] Building C object src/EWS/common/CMakeFiles/evolution-ews.dir/e-ews-query-to-restriction.c.o
/build/evolution-ews-3.56.2/src/EWS/common/e-ews-query-to-restriction.c: In function 'message_func_relative_months':
/build/evolution-ews-3.56.2/src/EWS/common/e-ews-query-to-restriction.c:856:35: error: implicit declaration of function 'camel_folder_search_util_add_months'; did you mean 'camel_search_util_add_months'? [-Wimplicit-function-declaration]
  856 |                 r->value.number = camel_folder_search_util_add_months (time (NULL), argv[0]->value.number);
      |                                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                   camel_search_util_add_months
/build/evolution-ews-3.56.2/src/EWS/common/e-ews-query-to-restriction.c:856:35: warning: nested extern declaration of 'camel_folder_search_util_add_months' [-Wnested-externs]
make[2]: *** [src/EWS/common/CMakeFiles/evolution-ews.dir/build.make:255: src/EWS/common/CMakeFiles/evolution-ews.dir/e-ews-query-to-restriction.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1111: src/EWS/common/CMakeFiles/evolution-ews.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 46%] Building C object src/Microsoft365/calendar/CMakeFiles/ecalbackendmicrosoft365.dir/e-cal-backend-m365-factory.c.o
[ 46%] Building C object src/Microsoft365/calendar/CMakeFiles/ecalbackendmicrosoft365.dir/e-cal-backend-m365-recur-blob.c.o
[ 47%] Building C object src/Microsoft365/calendar/CMakeFiles/ecalbackendmicrosoft365.dir/e-cal-backend-m365-utils.c.o
[ 47%] Linking C shared module libecalbackendmicrosoft365.so
[ 47%] Built target ecalbackendmicrosoft365
make: *** [Makefile:136: all] Error 2
```

### Additional context

https://github.com/NixOS/nixpkgs/pull/458325

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11.20251112.c5ae371`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/c9asdiqw1rf5qwdjz26f57hp68ppb8fc-source`


### Notify maintainers

@dasj19 @jtojnar 
 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/461607
