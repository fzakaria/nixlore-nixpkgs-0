From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernel: support empty-string values via `lib.kernel.freeform ""`
Date: Wed, 20 May 2026 03:09:00 +0000
Message-ID: <517382.rc3270996709@nixpkgs.nixlore.dev>
In-Reply-To: <517382.rc3259996384@nixpkgs.nixlore.dev>
References: <517382@nixpkgs.nixlore.dev> <517382.rc3259996384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517382#discussion_r3270996709
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generate-config.pl b/pkgs/os-specific/linux/kernel/generate-config.pl
> @@ -131,6 +141,33 @@ sub runConfig {
> [...]
> +    my @lines = <$in>;
> +    close $in;
> +    my %seen;
> +    for my $line (@lines) {
> +        if ($line =~ /^(?:# )?CONFIG_([A-Za-z0-9_]+)\b/ && exists $emptyStringAnswers{$1}) {
> +            $line = "CONFIG_$1=\"\"\n";
> +            $seen{$1} = 1;
> +        }

Pushed a fixup that does that. `make config` now writes the sentinel into `.config` for us, and a single `s/\Q$emptyStringSentinel\E//g` pass over `.config` and `include/config/auto.conf` strips it. Dropped the per-entry rewrite and the `%emptyStringAnswers` bookkeeping.
