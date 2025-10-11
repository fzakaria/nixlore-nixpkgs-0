From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidraw: 1.3.2 -> 1.4.1
Date: Sat, 11 Oct 2025 15:56:03 +0000
Message-ID: <451032.rc2422980079@nixpkgs.nixlore.dev>
In-Reply-To: <451032.patch.e34d04444be0@nixpkgs.nixlore.dev>
References: <451032@nixpkgs.nixlore.dev> <451032.patch.e34d04444be0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451032#discussion_r2422980079
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
> @@ -109,7 +112,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    # needs to be declared twice annoyingly
>    ORT_STRATEGY = "system";
>  
> -  postInstall = ''
> +  postInstall = lib.optionalString (stdenv.hostPlatform.isLinux) ''

```suggestion
  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
```
