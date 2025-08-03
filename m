From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] audit: 4.1.0 -> 4.1.1, enable uring support and bash completions
Date: Sun, 03 Aug 2025 17:04:35 +0000
Message-ID: <429438.rc2250053339@nixpkgs.nixlore.dev>
In-Reply-To: <429438.rc2249155539@nixpkgs.nixlore.dev>
References: <429438@nixpkgs.nixlore.dev> <429438.rc2249155539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429438#discussion_r2250053339
X-GitHub-Login: nikstur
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

On a FHS distro, they are also by default in libexec, so I don't know who uses them anyways. I agree, they should be removed and if you really care about this, you should just execute the shutdown yourself with `auditctl --signal`.
