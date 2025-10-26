From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: tolerate nixpkgs being read-only
Date: Sun, 26 Oct 2025 19:50:23 +0000
Message-ID: <455985.rc2464063177@nixpkgs.nixlore.dev>
In-Reply-To: <455985.patch.d48bf98bcf41@nixpkgs.nixlore.dev>
References: <455985@nixpkgs.nixlore.dev> <455985.patch.d48bf98bcf41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455985#discussion_r2464063177
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
> @@ -372,4 +373,5 @@ def write_version_suffix(build_flags: Args) -> None:
>      nixpkgs_path = nix.find_file("nixpkgs", build_flags)
>      rev = nix.get_nixpkgs_rev(nixpkgs_path)
>      if nixpkgs_path and rev:
> -        (nixpkgs_path / ".version-suffix").write_text(rev)
> +        with contextlib.suppress(OSError):

I would much prefer that we `logger.debug` here at least, so we have at least something in the `--debug` to understand what is happening here.
