From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-cli: fix command sandbox on Linux
Date: Thu, 06 Aug 2026 03:05:29 +0000
Message-ID: <526033.rc3725611772@nixpkgs.nixlore.dev>
In-Reply-To: <526033.patch.0338e9e3c71d@nixpkgs.nixlore.dev>
References: <526033@nixpkgs.nixlore.dev> <526033.patch.0338e9e3c71d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526033#discussion_r3725611772
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
> @@ -51,6 +55,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +  # agy runs agent commands inside its own nsjail, which bind-mounts only the
> +  # host's /lib, /lib64 and every directory on $PATH. On NixOS the binary's
> +  # glibc interpreter lives in /nix/store (on none of those), so the jail cannot
> +  # exec it and command execution fails; agy then falls back to running
> +  # unsandboxed on the host. Putting /nix/store on $PATH makes nsjail bind-mount
> +  # the store into the jail so the interpreter and every tool/library resolve.
> +  postFixup = lib.optionalString stdenvNoCC.isLinux ''
> +    wrapProgram $out/bin/agy --suffix PATH : /nix/store

isn't it bad idea ? PATH pollution reaches every child process. things that readdir PATH eg bash completion, compgen -c, which -a, will enumerate all paths in /nix/store
