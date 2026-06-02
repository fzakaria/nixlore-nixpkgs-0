From: "BohdanTkachenko" <BohdanTkachenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-cli: fix command sandbox on Linux
Date: Tue, 02 Jun 2026 18:19:52 +0000
Message-ID: <526033.rc3343477265@nixpkgs.nixlore.dev>
In-Reply-To: <526033.rc3331275787@nixpkgs.nixlore.dev>
References: <526033@nixpkgs.nixlore.dev> <526033.rc3331275787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526033#discussion_r3343477265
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

Nix store is world-readable by design and Nix does not really promise any runtime isolation for the Nix store. Any app, including the agy already has a full access to the Nix store by default.

What Nix promises is a build isolation which is not affected by this change.

However, because nsjail creates a new environment it does not have access to the Nix store, so in a way this change provides more access to nsjail - exposing the whole Nix store.

However this is not an issue IMO because:

1) On a system like Debian or Ubuntu nsjail will also have access to system-wide binaries and libraries. So it is intented to work this way.
2) Existing isolation tools like microvm.nix, nixos-containers, systemd-nspawn, bubblewrap-based sandboxes and even Nix's own build sandbox - they all provide an access to the global /nix/store either for the same reasons as we do here with agy or simply for better caching.
