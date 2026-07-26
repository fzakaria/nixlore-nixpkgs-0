From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plugp100: 5.1.5 -> 6.0.0.dev2
Date: Sun, 26 Jul 2026 11:44:50 +0000
Message-ID: <545576.rc3652404131@nixpkgs.nixlore.dev>
In-Reply-To: <545576.patch.04f6dc9792a5@nixpkgs.nixlore.dev>
References: <545576@nixpkgs.nixlore.dev> <545576.patch.04f6dc9792a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545576#discussion_r3652404131
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plugp100/default.nix b/pkgs/development/python-modules/plugp100/default.nix
> @@ -17,24 +18,28 @@
> [...]
> +  pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "petretiandrea";
>      repo = "plugp100";
> -    tag = finalAttrs.version;
> -    sha256 = "sha256-bPjgyScHxiUke/M5S6BOw7df7wbNuSy5ouVIK5guWxw=";
> +    tag = lib.replaceStrings [ "dev" ] [ "-dev." ] finalAttrs.version;

Debugged the build failures with Claude; looks like just a small typo:
```suggestion
    tag = lib.replaceStrings [ ".dev" ] [ "-dev." ] finalAttrs.version;
```
Expand this for an `npb` report for this tweak.
## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · 3c293e782c514503f6c6b623c0ec80c9b1a605f8 → 09070019403e6152bbdc828c9176afe46e77cad2\*

Expand this for a reproducible command.
```sh
npb --base 3c293e782c514503f6c6b623c0ec80c9b1a605f8 --head 09070019403e6152bbdc828c9176afe46e77cad2 --patch /dev/stdin -s x86_64-linux -s aarch64-linux -s aarch64-darwin <<'PATCH'
diff --git a/pkgs/development/python-modules/plugp100/default.nix b/pkgs/development/python-modules/plugp100/default.nix
index 40123a2a1f54..69ca4e84b79d 100644
--- a/pkgs/development/python-modules/plugp100/default.nix
+++ b/pkgs/development/python-modules/plugp100/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "petretiandrea";
     repo = "plugp100";
-    tag = lib.replaceStrings [ "dev" ] [ "-dev." ] finalAttrs.version;
+    tag = lib.replaceStrings [ ".dev" ] [ "-dev." ] finalAttrs.version;
     hash = "sha256-wYt51HwoRJzuJ+YW+mmB6ZosJGEz7DcRGfkFGQZ0DJE=";
   };
 
PATCH
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 1 package
- `python313Packages.plugp100`

### `aarch64-linux`

✅ → ✅ · 1 package
- `python313Packages.plugp100`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `python313Packages.plugp100`
