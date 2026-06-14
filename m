From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux/generate-config: disallow conflicting answers to choice questions
Date: Sun, 14 Jun 2026 10:13:37 +0000
Message-ID: <531605.rc3409371548@nixpkgs.nixlore.dev>
In-Reply-To: <531605.patch.09476e6bdd0d@nixpkgs.nixlore.dev>
References: <531605@nixpkgs.nixlore.dev> <531605.patch.09476e6bdd0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531605#discussion_r3409371548
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generate-config.pl b/pkgs/os-specific/linux/kernel/generate-config.pl
> @@ -100,7 +100,13 @@ sub runConfig {
> [...]
>                  my $answer = "";
>                  foreach my $name (keys %choices) {
> -                    $answer = $choices{$name} if ($answers{$name} || "") eq "y";
> +                    if (($answers{$name} || "") eq "y") {
> +                        if ($answer eq "") {
> +                            $answer = $choices{$name};
> +                        } else {
> +                            die "conflicting answers!"

```suggestion
                            die "conflicting answers for choice '$1'!"
```
