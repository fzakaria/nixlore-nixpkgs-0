From: "Marven11" <Marven11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vllm
Date: Thu, 09 Oct 2025 06:23:44 +0000
Message-ID: <450190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450190
X-GitHub-Login: Marven11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Install the `vllm` package from unstable nixpkgs. I also enable CUDA for that nixpkgs.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
/nix/store/a1vglvbl2lg951y0izm6bmzp8ggggxfq-flashmla-1.0.0/csrc/cutlass/include/cute/algorithm/copy.hpp(85): error: static assertion failed with "CopyAtom rank-mismatch."
      static_assert(SrcLayout::rank == PrdLayout::rank, "CopyAtom rank-mismatch.");
```

### Additional context

FlashMLA expects CUTLASS v3.9.0 but [v4.0.0 is presented](https://github.com/NixOS/nixpkgs/blob/c9b6fb798541223bbb396d287d16f43520250518/pkgs/development/python-modules/vllm/default.nix#L104)

I provided CUTLASS v3.9.0 to FlashMLA and successfully built it locally.

```patch
--- /home/xxx/default.nix      2025-10-09 14:00:51.707711069 +0800
+++ /etc/nixos/vllm/vllm.nix    2025-10-08 19:26:00.697376391 +0800
@@ -104,6 +104,12 @@
     tag = "v4.0.0";
     hash = "sha256-HJY+Go1viPkSVZPEs/NyMtYJzas4mMLiIZF3kNX+WgA=";
   };
+  cutlass_flashmla = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "cutlass";
+    tag = "v3.9.0";
+    hash = "sha256-Q6y/Z6vahASeSsfxvZDwbMFHGx8CnsF90IlveeVLO9g=";
+  };

   flashmla = stdenv.mkDerivation {
     pname = "flashmla";
@@ -124,7 +130,7 @@
     # flashmla normally relies on `git submodule update` to fetch cutlass
     buildPhase = ''
       rm -rf csrc/cutlass
-      ln -sf ${cutlass} csrc/cutlass
+      ln -sf ${cutlass_flashmla} csrc/cutlass
     '';

     installPhase = ''
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.49, NixOS, 25.05 (Warbler), 25.05.20250929.5ed4e25`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/mzchpp2c3mgdzl6ah0qxwcxg32cnlcfv-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/450190
