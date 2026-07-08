From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-cli: fix command sandbox on Linux
Date: Wed, 08 Jul 2026 01:55:45 +0000
Message-ID: <526033.rc3540731377@nixpkgs.nixlore.dev>
In-Reply-To: <526033.patch.0338e9e3c71d@nixpkgs.nixlore.dev>
References: <526033@nixpkgs.nixlore.dev> <526033.patch.0338e9e3c71d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526033#discussion_r3540731377
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
> @@ -41,7 +42,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>  
>    sourceRoot = ".";
>  
> -  nativeBuildInputs = lib.optionals stdenvNoCC.hostPlatform.isElf [ autoPatchelfHook ];
> +  nativeBuildInputs = lib.optionals stdenvNoCC.isLinux [
> +    autoPatchelfHook

suggestion (non-blocking): Use `stdenvNoCC.hostPlatform.isLinux` instead of `stdenvNoCC.isLinux`.

`stdenvNoCC.hostPlatform.isLinux` is the modern Nixpkgs standard and matches `hostPlatform` usage in the rest of this file.

```diff
-  nativeBuildInputs = lib.optionals stdenvNoCC.isLinux [
+  nativeBuildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [
```
