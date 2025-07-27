From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kea: 2.6.3 -> 3.0.0
Date: Sun, 27 Jul 2025 17:06:25 +0000
Message-ID: <428872.rc2234062566@nixpkgs.nixlore.dev>
In-Reply-To: <428872.rc2234055884@nixpkgs.nixlore.dev>
References: <428872@nixpkgs.nixlore.dev> <428872.rc2234055884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428872#discussion_r2234062566
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kea/package.nix b/pkgs/by-name/ke/kea/package.nix
> @@ -4,87 +4,109 @@
> [...]
> +      scripts/grabber.py \
> +      doc/sphinx/*.sh.in
>    '';
>  
>    outputs = [
>      "out"
>      "doc"
> -    "man"

Once a man output is configured the meson setup-hook  will automatically set mandir, so you can't set it. It believe that will result in a conflict.

Edit: the conflict apparently only comes up when you set `-Dmandir=...`.
