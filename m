From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: replace timezone hack with even worse timezone hack
Date: Sat, 17 Oct 2026 14:16:12 +0000
Message-ID: <575187.rc4302989424@nixpkgs.nixlore.dev>
In-Reply-To: <575187.patch.90a5ab5b86e3@nixpkgs.nixlore.dev>
References: <575187@nixpkgs.nixlore.dev> <575187.patch.90a5ab5b86e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575187#discussion_r4302989424
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steam/package.nix b/pkgs/by-name/st/steam/package.nix
> @@ -135,6 +130,10 @@ let
>          '';
>  
>          extraBwrapArgs = [
> +          # pressure-vessel expects to find the timezone info under /usr,
> +          # and falls back to weird behaviors otherwise

Maybe add a reference to what you found and shared in chat?

 - https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/be8ef5fae5ce14e13c18b255a793a2be8ab03ee5/pressure-vessel/runtime.c#L4183-4245
