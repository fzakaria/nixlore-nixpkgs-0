From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libstatgrab: fix license
Date: Sun, 29 Nov 2026 22:03:18 +0000
Message-ID: <595190.rc4733392184@nixpkgs.nixlore.dev>
In-Reply-To: <595190.rc4733225331@nixpkgs.nixlore.dev>
References: <595190@nixpkgs.nixlore.dev> <595190.rc4733225331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595190#discussion_r4733392184
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libstatgrab/package.nix b/pkgs/by-name/li/libstatgrab/package.nix
> @@ -21,7 +21,10 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://www.i-scream.org/libstatgrab/";
>      description = "Library that provides cross platforms access to statistics about the running system";
>      maintainers = [ ];
> -    license = lib.licenses.gpl2;
> +    license = [

From the Nixpkgs manual ([Link](https://nixos.org/manual/nixpkgs/stable/#lib.licenses.AND)):

> ### `lib.licenses.AND [ ... ]`
>
> If the user must simultaneously abide by the rules of two or more licenses, use `AND`.

However, this is not the case for `libstatgrab`.

> The library part of libstatgrab is licensed under the GNU LGPL, but the tools and examples are licensed under the GNU GPL.

So different parts of the code have different licenses. But each part has a single license.

I found [this](https://discourse.nixos.org/t/compound-licenses/78532) on NixOS Discourse:

> The reason that `meta.license` accepts a list is to mention the licenses for *different parts* of the same package.

Which applies for `libstatgrab`.

I'm not 100% sure on the convention here and just wanted to bring this to your attention. if you still think `AND` is the right choice, I'm happy to switch to that.
