From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernel: support empty-string values via `lib.kernel.freeform ""`
Date: Mon, 24 Aug 2026 06:31:51 +0000
Message-ID: <517382.rc3841148350@nixpkgs.nixlore.dev>
In-Reply-To: <517382.rc3422530712@nixpkgs.nixlore.dev>
References: <517382@nixpkgs.nixlore.dev> <517382.rc3422530712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517382#discussion_r3841148350
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generate-config.pl b/pkgs/os-specific/linux/kernel/generate-config.pl
> @@ -131,6 +142,34 @@ sub runConfig {
> [...]
> +# Substituting the sentinel out of .config wouldn't work: `make config` rejects
> +# an empty interactive answer and keeps any non-empty defconfig default (e.g.
> +# CONFIG_LOCALVERSION="-v8"), so the sentinel never reaches .config for those.
> +sub forceEmptyString {
> +    my ($path) = @_;
> +    return unless -f $path;
> +    open my $in, "<", $path or die "Could not read $path: $!";
> +    my @lines = <$in>;

Done. The script now rewrites `.config` one line at a time.
