From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server: fix missing DNSSEC DO bit in authoritative response
Date: Wed, 10 Jun 2026 12:24:41 +0000
Message-ID: <530334.rc3388231580@nixpkgs.nixlore.dev>
In-Reply-To: <530334.patch.adc33d694dce@nixpkgs.nixlore.dev>
References: <530334@nixpkgs.nixlore.dev> <530334.patch.adc33d694dce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530334#discussion_r3388231580
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/technitium-dns-server/package.nix b/pkgs/by-name/te/technitium-dns-server/package.nix
> @@ -41,6 +41,12 @@ buildDotnetModule rec {
>      libmsquic
>    ];
>  
> +  # Confirmed correct by upstream, remove when fixed in a release:
> +  # https://github.com/TechnitiumSoftware/DnsServer/issues/1967
> +  patches = [
> +    ./dnssec-do-bit-fix.patch
> +  ];

The removal guidance is a bit ambiguous for future maintainers (“when fixed in a release”). Consider tightening the comment to specify the first upstream version that includes the fix (or the upstream commit/PR that lands it) so it’s clear exactly when this patch can be dropped.
