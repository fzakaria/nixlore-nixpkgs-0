From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hickory-dns: 0.25.2 -> 0.26.0, enable features and tests
Date: Sat, 18 Apr 2026 09:01:43 +0000
Message-ID: <510644.rc3104905846@nixpkgs.nixlore.dev>
In-Reply-To: <510644.patch.d3d5e171aaa9@nixpkgs.nixlore.dev>
References: <510644@nixpkgs.nixlore.dev> <510644.patch.d3d5e171aaa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510644#discussion_r3104905846
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hickory-dns/package.nix b/pkgs/by-name/hi/hickory-dns/package.nix
> @@ -1,44 +1,95 @@
> [...]
> +  buildFeatures = [
> +    "blocklist"
> +    "dnssec-ring"
> +    "h3-ring"
> +    "https-ring"
> +    "quic-ring"
> +    "recursor"
> +    "rustls-platform-verifier"

You should add `systemd` here and enable the integration in the systemd unit: https://github.com/hickory-dns/hickory-dns/pull/3576

And `prometheus-metrics`.
