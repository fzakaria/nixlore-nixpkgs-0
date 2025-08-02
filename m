From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] audit: 4.1.0 -> 4.1.1, enable uring support and bash completions
Date: Sat, 02 Aug 2025 07:35:50 +0000
Message-ID: <429438.rc2249157504@nixpkgs.nixlore.dev>
In-Reply-To: <429438.rc2249155539@nixpkgs.nixlore.dev>
References: <429438@nixpkgs.nixlore.dev> <429438.rc2249155539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429438#discussion_r2249157504
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
> @@ -78,12 +75,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # See also https://github.com/linux-audit/audit-userspace?tab=readme-ov-file#starting-and-stopping-the-daemon
> +  # We could pass --disable-legacy-scripts to configure instead, but
> +  # that might cause compliance issues. $bin depends on bash anyways,
> +  # we have the augenrules script.
> +  postInstall = ''
> +    installShellCompletion --bash init.d/audit.bash_completion
> +    moveToOutput libexec/libexec/initscripts/legacy-actions "$bin"
> +  '';

Actually hold on, the legacy scripts point to `/sbin/auditctl`, so they never worked to begin with. We should just remove them, seems absolutely no one uses them or there'd have been a bug report about that.
