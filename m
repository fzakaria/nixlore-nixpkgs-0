From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] audit: 4.1.0 -> 4.1.1, enable uring support and bash completions
Date: Sat, 02 Aug 2025 07:26:30 +0000
Message-ID: <429438.rc2249155539@nixpkgs.nixlore.dev>
In-Reply-To: <429438.patch.025afda8d8ea@nixpkgs.nixlore.dev>
References: <429438@nixpkgs.nixlore.dev> <429438.patch.025afda8d8ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429438#discussion_r2249155539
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

After the README updates upstream, i decided its probably best for now to keep the legacy scripts for people that are interested in compliance. I plan to remove them once i figured out a way to log who triggers systemctl commands. Systemd is already aware of who tries to do systemctl stuff, and it knows about audit. I imagine we could just add a piece of code that logs an audit entry whenever someone tries something funny. But that is a project for future me.
