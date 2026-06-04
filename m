From: "BohdanTkachenko" <BohdanTkachenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-cli: fix command sandbox on Linux
Date: Thu, 04 Jun 2026 01:04:38 +0000
Message-ID: <526033.rc3352820972@nixpkgs.nixlore.dev>
In-Reply-To: <526033.rc3331306772@nixpkgs.nixlore.dev>
References: <526033@nixpkgs.nixlore.dev> <526033.rc3331306772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526033#discussion_r3352820972
X-GitHub-Login: BohdanTkachenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
> @@ -62,6 +66,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # agy runs agent commands inside its own nsjail, which bind-mounts only the
> +  # host's /lib, /lib64 and every directory on $PATH. On NixOS the binary's
> +  # glibc interpreter lives in /nix/store (on none of those), so the jail cannot
> +  # exec it and command execution fails; agy then falls back to running
> +  # unsandboxed on the host. Putting /nix/store on $PATH makes nsjail bind-mount
> +  # the store into the jail so the interpreter and every tool/library resolve.
> +  postFixup = lib.optionalString stdenv.isLinux ''
> +    wrapProgram $out/bin/agy --prefix PATH : /nix/store

FHS version of VSCode and (Antigravity IDE also has FHS version) creates a standard Linux file structure (/usr/bin, /usr/lib, etc.) which is missing on NixOS. Some VSCode extensions have paths hardcoded and they expect tools to be in /usr/bin. So FHS version just creates bwrap with FHS structure.

In case of Antigravity there is no hardcoded path, it uses tools from PATH, so there is no need for FHS. However, Antigravity creates it's own sandbox using nsjail. It still uses `$PATH` to get all the tools installed locally, but it has no idea that these tools are in /nix/store and all binaries in PATH are actually symlinks to the /nix/store.

Luckily, when it sees some path in `$PATH` it actually adds it to the sandbox, so just by adding /nix/store to the `$PATH` we are forcing Antigravity to mount /nix/store, so it is available in the sandbox and all symlinks start working again.
