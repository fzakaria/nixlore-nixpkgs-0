From: "HugoMartel" <HugoMartel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Thu, 15 Oct 2026 23:14:53 +0000
Message-ID: <544993.rc4289220233@nixpkgs.nixlore.dev>
In-Reply-To: <544993.rc4274598449@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.rc4274598449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r4289220233
X-GitHub-Login: HugoMartel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/rocqide/default.nix b/pkgs/development/rocq-modules/rocqide/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +  prefixKey = "-prefix ";
> +
> +  useDune = true;
> +  opam-name = pname;
> +
> +  buildInputs = [
> +    copyDesktopItems
> +    wrapGAppsHook3

I took these dependencies mostly from the `coq.override { buildIde = true; }` derivation, and they used `nativeBuildInputs` for everything but it seems wrong in the original derivation since we don't need their executables for the build process. But for `wrapGAppsHook3` and `copyDesktopItems` this seems right since they are used (implicitly) as executables in the derivation.

https://github.com/NixOS/nixpkgs/blob/efb16cc13b54f12633e466fb15615d5073c483dc/pkgs/applications/science/logic/coq/default.nix#L229
