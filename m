From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tor: test: Build out a private Tor network to make test end-to-end
Date: Sat, 14 Mar 2026 20:50:36 +0000
Message-ID: <498207.rc2935811597@nixpkgs.nixlore.dev>
In-Reply-To: <498207.patch.92498765b4b6@nixpkgs.nixlore.dev>
References: <498207@nixpkgs.nixlore.dev> <498207.patch.92498765b4b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498207#discussion_r2935811597
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tor.nix b/nixos/tests/tor.nix
> @@ -1,30 +1,467 @@
> [...]
> +  mkDANode = name: {
> +    networking.firewall.allowedTCPPorts = [
> +      80
> +      9001
> +    ];
> +
> +    environment.systemPackages = [ pkgs.nyx ];
> +

```suggestion
```

I can't tell for sure, but it doesn't appear that nyx is in use here and the test passes without this inclusion. Is this placed here intentionally?
