From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.torch
Date: Fri, 11 Sep 2026 11:21:16 +0000
Message-ID: <560210.c5633675178@nixpkgs.nixlore.dev>
In-Reply-To: <560210@nixpkgs.nixlore.dev>
References: <560210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560210#issuecomment-5633675178
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the the `postFetch` section is already doing git commands `aiter` code be brought in like so:

```diff
    postFetch = ''
      cd $out
      git reset --hard HEAD
      for submodule in $(git config --file .gitmodules --get-regexp path | awk '{print $2}' | grep '^third_party/' | grep -v '^third_party/triton$'); do
        git submodule update --init --recursive "$submodule"
      done
+      cd third_party
+      git clone --depth 1 --branch "v0.1.11" -c advice.detachedHead=false https://github.com/ROCm/aiter.git
      find "$out" -name .git -print0 | xargs -0 rm -rf
    ''; 
```
The hash supplied to and checked by `fetchFromGithub` will include those files in the calculation. Maybe that could be written as a bunch of `mv` commands in a `postUnpack` phase working on 3 separate source fetches.

The `cmake` reference to `git` in `v3src/CMakeLists.txt` can be commented out wholesale. ([v0.12b, lines change depending on the checkout](https://github.com/ROCm/aotriton/blob/0.12b/v3src/CMakeLists.txt#L93-L137)). That would eventually need a patch with some refactoring and a new build flags upstream to make permanent. (removing `.git`is needed to make the `src` hash stable but also breaks the `cmake` logic even if the `git`binary is available) 

For v0.12b you need:
- a patch commenting out the git checkout cmake code https://github.com/ROCm/aotriton/blob/0.12b/v3src/CMakeLists.txt#L93-L137
- env + `AOTRITON_GIT_TREESHA1 = "35bfbd0ebe2fd774e97cdc12421592c23f59abfe"; #git rev-parse 'HEAD^{tree}'`
- the postFetch change above

Some additional changes accumulated while hacking on a v0.13b checkout ([needed for](https://github.com/pytorch/pytorch/blob/v2.14.0/cmake/External/aotriton.cmake#L12) https://github.com/NixOS/nixpkgs/pull/559522)
- env + `AOTRITON_GIT_TREESHA1 = "0a9c220761603465c794bc6522564452d43ebc23"; #git rev-parse 'HEAD^{tree}'` 
- adding `pip` and `virtualenv` 
- patching a pip invocation to use `--no-build-isolation` (I'm unclear on why pip + virtualenv work the way they do)

I can test multi-arch builds based on v0.12b source change given what you've written @Wenceslaw. Thank you.
