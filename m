From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: tolerate nixpkgs being read-only
Date: Mon, 27 Oct 2025 11:24:48 +0000
Message-ID: <455985.rc2465302174@nixpkgs.nixlore.dev>
In-Reply-To: <455985.rc2464063177@nixpkgs.nixlore.dev>
References: <455985@nixpkgs.nixlore.dev> <455985.rc2464063177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455985#discussion_r2465302174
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

Good idea.  I added a `logging.debug` call which would output something like

```
debug: nixos_rebuild.services: ignoring error while writing '.version-suffix' to nixpkgs: [Errno 30] Read-only file system: '/path/to/read-only/nixpkgs/.version-suffix'
```

(but note that this is currently suppressed by the [`logger.setLevel(logging.INFO)` at the top of the module](https://github.com/NixOS/nixpkgs/blob/6a08e6bb4e46ff7fcbb53d409b253f6bad8a28ce/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py#L19)).
