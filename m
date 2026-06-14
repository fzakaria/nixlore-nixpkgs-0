From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux/generate-config: disallow conflicting answers to choice questions
Date: Sun, 14 Jun 2026 10:32:28 +0000
Message-ID: <531605.rc3409391984@nixpkgs.nixlore.dev>
In-Reply-To: <531605.rc3409371548@nixpkgs.nixlore.dev>
References: <531605@nixpkgs.nixlore.dev> <531605.rc3409371548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531605#discussion_r3409391984
X-GitHub-Login: K900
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

It prints right after the question so

```
GOT: Preemption Model
GOT:   1. No Forced Preemption (Server) (PREEMPT_NONE)
GOT:   2. Voluntary Kernel Preemption (Desktop) (PREEMPT_VOLUNTARY)
GOT: > 3. Preemptible Kernel (Low-Latency Desktop) (PREEMPT)
GOT:   4. Scheduler controlled preemption model (PREEMPT_LAZY)
conflicting answers! at /nix/store/myhch6k5vg5qqb1lmdmh0dkkhi39qkv2-generate-config.pl line 107.
```
