From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: allow spaces in pathsToLink
Date: Tue, 14 Oct 2025 23:53:38 +0000
Message-ID: <451871.rc2430775948@nixpkgs.nixlore.dev>
In-Reply-To: <451871.patch.fbe214434a67@nixpkgs.nixlore.dev>
References: <451871@nixpkgs.nixlore.dev> <451871.patch.fbe214434a67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451871#discussion_r2430775948
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/builder.pl b/pkgs/build-support/buildenv/builder.pl
> @@ -15,7 +15,8 @@
>  my $out = $ENV{"out"};
>  my $extraPrefix = $ENV{"extraPrefix"};
> 
> -my @pathsToLink = split ' ', $ENV{"pathsToLink"};
> +my @pathsToLink = split /(?<!\\) /, $ENV{"pathsToLink"};
> +@pathsToLink = map { s/\\ / /g; $_ } @pathsToLink;

Here's the JSON-based workaround:

```suggestion
my @pathsToLink = @{decode_json $ENV{"pathsToLinkJSON"}};
```
