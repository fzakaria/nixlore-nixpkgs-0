From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: tolerate nixpkgs being read-only
Date: Mon, 27 Oct 2025 16:41:29 +0000
Message-ID: <455985.rc2466355193@nixpkgs.nixlore.dev>
In-Reply-To: <455985.rc2464063177@nixpkgs.nixlore.dev>
References: <455985@nixpkgs.nixlore.dev> <455985.rc2464063177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455985#discussion_r2466355193
X-GitHub-Login: Yarny0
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

It didn't show when I tested it with `--debug`. But it showed up when I tested it with `--debug` after I changed the log level at the module's top.  I may have missed something, but I still suspect the `setLevel` at the module's top to hide the debug output.

This is not related to the pull request at hand, but I still wanted to report my observation here to avoid a possible logging problem going overlooked.
