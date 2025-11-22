From: "jackshunn" <jackshunn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gt-0-unstable
Date: Sat, 22 Nov 2025 02:03:59 +0000
Message-ID: <453940.c3565301409@nixpkgs.nixlore.dev>
In-Reply-To: <453940@nixpkgs.nixlore.dev>
References: <453940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453940#issuecomment-3565301409
X-GitHub-Login: jackshunn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went on this adventure today. Here are my takeaways.
### For anyone searching for the last successful hydra job before this error see: 
https://hydra.nixos.org/eval/1819084?filter=gt.x86_64-linux&full=#tabs-still-succeed
Date: October 5, 2025 
Git ref: 8068f3e8514b3a41be0f0d0a96783270bf38f98f
_**Question:** Is a hydra evaluation the best way to find an old nixpkgs-unstable ref with good cache.nixos.org performance? Let me know if there's a better way_

### And the first failing hydra job for reference:
https://hydra.nixos.org/build/308984871

### I spent some time following the fix steps from https://github.com/NixOS/nixpkgs/issues/445447
Here are my notes:
> 1. Check for updates. Upstream might already have published a version with the cmake version increased to 3.10+. In this case, just open a regular update pull request.

[linux-usb-gadgets/gt](https://github.com/linux-usb-gadgets/gt) doesn't track versions as far as I can tell.

> 2. Check for upstream commits. They may have added the cmake bump but not made a release. In this case, either update to an `-unstable` version, or `fetchpatch` the commit. Don't forget to add `?full_index=1` to github patch fetching. In case where upstream adjusted their github actions files, it may make sense to use `fetchpatch2 { url = ...; hash = ...; includes = [ "CMakeLists.txt" ];}` to avoid merge conflicts with ci files (such as gh actions, see e.g. https://github.com/NixOS/nixpkgs/pull/445295/files)

Not fixed in upstream. See: https://github.com/linux-usb-gadgets/gt/blob/master/source/CMakeLists.txt#L1

> 3. Check upstream PRs. If these are not yet merged, download the patch and vendor it within nixpkgs. Add a comment where you got the patch from.

None of the current 3 PR's change the minimum CMake version.

> 4. If upstream is generally responsive and active, write a patch and open a PR upstream. Then go back to option 3.

Seems somewhat active. A PR editing the cmake file was merged 5 months ago. I'm not comfortable, personally, to bump the cmake compatability.

> 5. Check other package repositories. Gentoo already did the cmake 4 update before we did. They have a lot of cmake 4 compat patches which we can fetch instead of authoring them.

AUR depends on Cmake v3 (https://aur.archlinux.org/packages/gt-git)
Alpine added the `-DCMAKE_POLICY_VERSION_MINIMUM=3.5` flag (https://gitlab.alpinelinux.org/alpine/aports/-/blob/master/community/gadget-tool/APKBUILD#L32)

> 6. Write your own patch (or `substituteInPlace`) within nixpkgs

I see there's an open PR #453965 to patch with `cmake_minimum_required(VERSION ${cmake.version})`

> 7. (Only if there is multiple package variants): If cmake 4 compat exists with some variants and not others, overriding by cmake flag may make sense, e.g.: 

I don't know what `multiple package variants` means, but I don't think that's the case here.

### Question
Is there any more discussion worth having here or are we just waiting for the quick and dirty patch to merge?
