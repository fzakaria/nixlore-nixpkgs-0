From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] singularity: 4.4.1 -> 4.4.2
Date: Sun, 01 Nov 2026 23:34:09 +0000
Message-ID: <528612.rc4437825088@nixpkgs.nixlore.dev>
In-Reply-To: <528612.patch.3939b1c0c0bc@nixpkgs.nixlore.dev>
References: <528612@nixpkgs.nixlore.dev> <528612.patch.3939b1c0c0bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528612#discussion_r4437825088
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/packages.nix b/pkgs/applications/virtualization/singularity/packages.nix
> @@ -82,6 +82,16 @@ let
> [...]
> +          # mksquashfs, fusermount, ...) only via the "root search path" and
> +          # "user search path" directives, no longer via env.DefaultPath.
> +          # Inject the Nixpkgs binary paths into both defaults.
> +          "pkg/util/singularityconf/config.go" = [
> +            # root search path
> +            "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
> +            # user search path
> +            "$PATH:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"

This doesn't fit well with the `sourceFilesWithDefaultPaths` semantics (`systemBinPaths` prefixing `$PATH`), but is backport friendly.

Let's merge this first, and I'll split `apptainer` and `singularity` later.
