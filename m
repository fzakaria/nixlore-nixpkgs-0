From: "AdrielVelazquez" <AdrielVelazquez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-cli: fix command sandbox on Linux
Date: Mon, 01 Jun 2026 01:33:37 +0000
Message-ID: <526033.rc3331275787@nixpkgs.nixlore.dev>
In-Reply-To: <526033.patch.0338e9e3c71d@nixpkgs.nixlore.dev>
References: <526033@nixpkgs.nixlore.dev> <526033.patch.0338e9e3c71d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526033#discussion_r3331275787
X-GitHub-Login: AdrielVelazquez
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

Wouldn't this expose the entirety of the nix-store to agy. Wouldn't this blur the line of the isolation promised by nix?
