From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: always --update --host shebangs
Date: Sun, 18 Jan 2026 13:59:01 +0000
Message-ID: <481311.rc2702434359@nixpkgs.nixlore.dev>
In-Reply-To: <481311.rc2702425057@nixpkgs.nixlore.dev>
References: <481311@nixpkgs.nixlore.dev> <481311.rc2702425057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481311#discussion_r2702434359
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
> @@ -101,8 +102,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    # necessary for FreeBSD code path in configure
> +  #
> +  # Specifically, `wcurl` is distributed to $bin, so should be patched with
> +  # host's runtimeShell. This is done before patching the rest of the scripts
> +  # because patchShebangs doesn't patch already patched scripts.
>    postPatch = ''
>      substituteInPlace ./config.guess --replace-fail /usr/bin/uname uname
> +    patchShebangs --host scripts/wcurl

On a 2nd thought, I wonder why `--update` wasn't used here:

```diff
diff --git i/pkgs/build-support/setup-hooks/patch-shebangs.sh w/pkgs/build-support/setup-hooks/patch-shebangs.sh
index 5bd1f5078ad0..e15be2dc8443 100644
--- i/pkgs/build-support/setup-hooks/patch-shebangs.sh
+++ w/pkgs/build-support/setup-hooks/patch-shebangs.sh
@@ -162,7 +162,7 @@ patchShebangsAuto () {
         if [[ "$output" != out && "$output" = "$outputDev" ]]; then
             patchShebangs --build "$prefix"
         else
-            patchShebangs --host "$prefix"
+            patchShebangs --update --host "$prefix"
         fi
     fi
 }
```
