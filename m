From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernel: support empty-string values via `lib.kernel.freeform ""`
Date: Mon, 18 May 2026 17:15:50 +0000
Message-ID: <517382.rc3260730860@nixpkgs.nixlore.dev>
In-Reply-To: <517382.rc3259996384@nixpkgs.nixlore.dev>
References: <517382@nixpkgs.nixlore.dev> <517382.rc3259996384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517382#discussion_r3260730860
X-GitHub-Login: doronbehar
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

> Since we're using such a unique sentinel value, we could just do a global replace on the file, couldn't we?

You mean, with something like

```sh
substituteInPlace $buildRoot/{.config,include/config/auto.conf} --replace-fail __NIXPKGS_EMPTY_STRING__ ""
```
?
