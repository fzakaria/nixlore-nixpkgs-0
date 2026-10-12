From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-git-sh: 0-unstable-2026-08-06 -> 0-unstable-2026-10-17
Date: Mon, 12 Oct 2026 08:57:31 +0000
Message-ID: <570847.rc4246243334@nixpkgs.nixlore.dev>
In-Reply-To: <570847.rc4239326744@nixpkgs.nixlore.dev>
References: <570847@nixpkgs.nixlore.dev> <570847.rc4239326744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570847#discussion_r4246243334
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fz/fzf-git-sh/package.nix b/pkgs/by-name/fz/fzf-git-sh/package.nix
> @@ -20,62 +20,71 @@
> [...]
> +    hash = "sha256-pu3qAtY/M5IPfRHGKhC1rFscSCBvgnjaD2KlAXbZ8L0=";
>    };
>  
>    dontBuild = true;
>    doInstallCheck = true;
>  
>    postPatch = ''
>      sed -i \

It's not impossible, but in some cases one sed expression would require multiple lines of substituteInPlace, so being able to use `\b` and `!` with sed is very useful here (plus I don't think there's an equivalent to sed's `/d` command with substituteInPlace, so we'd just have to include the whole line in that case). And we can't emulate \b with spaces, as upstream have things like `echo cat` at the end of a line, and `"${pager:-cat}"`.

In my opinion it's better to stick with sed for this, but I don't mind being overruled.
