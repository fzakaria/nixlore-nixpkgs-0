From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernel: support empty-string values via `lib.kernel.freeform ""`
Date: Sun, 30 Aug 2026 11:06:39 +0000
Message-ID: <517382.rc3889184355@nixpkgs.nixlore.dev>
In-Reply-To: <517382.rc3887891936@nixpkgs.nixlore.dev>
References: <517382@nixpkgs.nixlore.dev> <517382.rc3887891936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517382#discussion_r3889184355
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generate-config.pl b/pkgs/os-specific/linux/kernel/generate-config.pl
> @@ -137,6 +143,21 @@ sub runConfig {
> [...]
> +    local $^I = ""; # edit in place
> +    while (<>) {
> +        if (/^CONFIG_([^=]+)=/ && exists $emptyStringAnswers{$1}) {
> +            $_ = "CONFIG_$1=\"\"\n";
> +        }
> +        print;
> +    }
> +}

> Are you sure that with the above this is still needed? Could it be it does nothing?

I just checked, and indeed this is still needed. Also it builds fine so it seems.
