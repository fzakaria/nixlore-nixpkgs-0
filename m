From: "BohdanTkachenko" <BohdanTkachenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-cli: fix command sandbox on Linux
Date: Tue, 02 Jun 2026 18:27:11 +0000
Message-ID: <526033.rc3343519343@nixpkgs.nixlore.dev>
In-Reply-To: <526033.rc3331306772@nixpkgs.nixlore.dev>
References: <526033@nixpkgs.nixlore.dev> <526033.rc3331306772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526033#discussion_r3343519343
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

I applied the fix, just to make it a bit cleaner and avoid the confusion. But I'd like to note that the scenario you're describing should not be happening because all binaries in Nix store have a unique per-generation hash, so `gcc` should not resolve to `gcc` in the store. You still need a valid `gcc` symlink in your PATH pointing to the store binary in order to use it. nsjail inherits the PATH which has the symlink, but inside of the nsjail it becomes broken since there is no Nix store.

Another question to consider if maybe there is a better way to expose the Nix store to the nsjail instead of relying on this hack? But I do not know the answer.
