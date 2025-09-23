From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Build Failures with CMake 4
Date: Tue, 23 Sep 2025 08:03:59 +0000
Message-ID: <445447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445447
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# What broke?

- https://github.com/NixOS/nixpkgs/pull/394444

@biodranik and @emilazy did an amazing job updating our cmake. This update was long overdue, and it finally happened. But as is common with these updates on build systems, a lot of dependents broke. This tracking issue is intended to track current failures as well as ongoing fix PRs.

# How to find broken packages

I plan to grep through hydra logs. In the meantime, you can look at the current [staging-next](https://github.com/NixOS/nixpkgs/pull/444862) on https://malob.github.io/nix-review-tools-reports/ and find fails with `Compatibility with CMake < 3.5 has been removed from CMake.` (e.g. [`gl2ps`](https://hydra.nixos.org/build/307936072/nixlog/1), [`tlsh`](https://hydra.nixos.org/build/308142117/nixlog/24)). If anyone else already has a a tool to search through hydra logs for a specific string, help here would be appreciated.

# How to fix broken packages

`CMakeLists.txt` should contain a minimum version definition:
```
cmake_minimum_required(VERSION 3.10)
```
Versions older than <3.5 are unsupported by cmake 4. Versions between 3.5<=version<3.10 are deprecated and will lose support in a bit. The goal is to bump cmake compat version to at least 3.10+ so we won't have the same issues in half a year again.
If you are authoring patches, prefer bumping straight to 3.10.

1) Check for updates. Upstream might already have published a version with the cmake version increased to 3.10+. In this case, just open a regular update pull request.
2) Check for upstream commits. They may have added the cmake bump but not made a release. In this case, either update to an `-unstable` version, or `fetchpatch` the commit. Don't forget to add `?full_index=1` to github patch fetching. In case where upstream adjusted their github actions files, it may make sense to use `fetchpatch2 { url = ...; hash = ...; includes = [ "CMakeLists.txt" ];}` to avoid merge conflicts with ci files (such as gh actions, see e.g. https://github.com/NixOS/nixpkgs/pull/445295/files)
3) Check upstream PRs. If these are not yet merged, download the patch and vendor it within nixpkgs. Add a comment where you got the patch from.
4) If upstream is generally responsive and active, write a patch and open a PR upstream. Then go back to option 3.
5) Check other package repositories. Gentoo already did the cmake 4 update before we did. They have a lot of cmake 4 compat patches which we can fetch instead of authoring them.
6) Write your own patch (or `substituteInPlace`) within nixpkgs
7) (Only if there is multiple package variants): If cmake 4 compat exists with some variants and not others, overriding by cmake flag may make sense, e.g.: https://github.com/NixOS/nixpkgs/blob/589e4d09200c1629ce69630818c75cb1b7c0bb91/pkgs/servers/sql/mariadb/default.nix#L313-L316 (though 3.10 would be preferable over 3.5)

# Failures / Fixes

- [x] avy #501689
- [x] cmtk #488619 #506861
- [x] eiskaltdcpp #471534
- [x] emiluaPlugins.tdlib #502863
- [x] gossip #522283
- [x] keyleds #502864
- [x] libdynd #502867
- [x] multivnc #506445
- [x] netifd #501833
- [x] odyssey #502873
- [x] pidginPackages.purple-lurch #502876
- [x] pvsneslib #502877
- [x] retrofe #502880
- [x] retroshare #507625
- [x] rx #506864
- [x] soapysdr-sdrplay #446040
- [x] zdoom #506420

---
GitHub: https://github.com/NixOS/nixpkgs/issues/445447
