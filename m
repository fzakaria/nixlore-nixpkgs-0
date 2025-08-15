From: "schlichtanders" <schlichtanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: epson-201106w
Date: Fri, 15 Aug 2025 21:27:31 +0000
Message-ID: <434080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434080
X-GitHub-Login: schlichtanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

when switching to new channel 25.05 my previously working setup (24.10) now throws the following error during build 
```
pagemanager.c: In function 'pageManagerCreate':
pagemanager.c:155:63: error: implicit declaration of function 'raster_helper_create_pipeline' [-Wimplicit-function-declaration]
  155 |                 privateData->pipeline = (EpsRasterPipeline *) raster_helper_create_pipeline(&page, EPS_RASTER_PROCESS_MODE_FETCHING);
      |                                                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
pagemanager.c:155:41: warning: cast to pointer from integer of different size [-Wint-to-pointer-cast]
  155 |                 privateData->pipeline = (EpsRasterPipeline *) raster_helper_create_pipeline(&page, EPS_RASTER_PROCESS_MODE_FETCHING);
      |                                         ^
pagemanager.c: In function 'pageManagerDestroy':
pagemanager.c:188:25: error: implicit declaration of function 'raster_helper_destroy_pipeline' [-Wimplicit-function-declaration]
  188 |                         raster_helper_destroy_pipeline(privateData->pipeline);
      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[3]: *** [Makefile:411: pagemanager.lo] Error 1
make[3]: Leaving directory '/build/epson-inkjet-printer-filter-1.0.0/src/pagemanager'
make[2]: *** [Makefile:511: all-recursive] Error 1
make[2]: Leaving directory '/build/epson-inkjet-printer-filter-1.0.0/src'
make[1]: *** [Makefile:462: all-recursive] Error 1
make[1]: Leaving directory '/build/epson-inkjet-printer-filter-1.0.0'
make: *** [Makefile:373: all] Error 2
error: builder for '/nix/store/fv27r9604xrhd5sz8z4k1jzhv6vbxx1g-epson-201106w-1.0.1.drv' failed with exit code 2
```

### Steps to reproduce

I guess simply adding the package to your printing drivers in nixos configuration.nix will also create the error for you
```nix
services.printing.drivers = [
    pkgs.epson-201106w
]
```  

### Expected behaviour

there should not be an error

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.4, NixOS, 24.11 (Vicuna), 24.11.717484.26245db0cb55`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-25.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers


@nphilou 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/434080
