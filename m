From: "imcvampire" <imcvampire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-switch: use cargo-tauri.hook for Darwin .app bundle
Date: Tue, 14 Jul 2026 18:39:37 +0000
Message-ID: <541721.rc3581710257@nixpkgs.nixlore.dev>
In-Reply-To: <541721.patch.444b773f1c42@nixpkgs.nixlore.dev>
References: <541721@nixpkgs.nixlore.dev> <541721.patch.444b773f1c42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541721#discussion_r3581710257
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cc-switch/package.nix b/pkgs/by-name/cc/cc-switch/package.nix
> @@ -60,18 +71,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    moreutils
>      nodejs
>      pnpmConfigHook
>      pnpm_10
>    ]
> -  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
> -    copyDesktopItems
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [

```suggestion
  ++ lib.optionals stdenv.hostPlatform.isUnix [
```

Should we add these things for other unix platforms too?
