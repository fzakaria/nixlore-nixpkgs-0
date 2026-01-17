From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofimoji: Allow usage on Darwin platforms
Date: Sat, 17 Jan 2026 11:29:51 +0000
Message-ID: <480317.rc2700982643@nixpkgs.nixlore.dev>
In-Reply-To: <480317.patch.c34e1856b80d@nixpkgs.nixlore.dev>
References: <480317@nixpkgs.nixlore.dev> <480317.patch.c34e1856b80d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480317#discussion_r2700982643
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofimoji/package.nix b/pkgs/by-name/ro/rofimoji/package.nix
> @@ -3,9 +3,10 @@
> [...]
>    fetchFromGitHub,
>    installShellFiles,
> +  stdenv,
>  
> -  waylandSupport ? true,
> -  x11Support ? true,
> +  waylandSupport ? stdenv.isLinux,
> +  x11Support ? stdenv.isLinux,

```suggestion
  x11Support ? (!stdenv.isDarwin),
```
