From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tor: test: Build out a private Tor network to make test end-to-end
Date: Sat, 14 Mar 2026 20:47:39 +0000
Message-ID: <498207.rc2935808764@nixpkgs.nixlore.dev>
In-Reply-To: <498207.patch.92498765b4b6@nixpkgs.nixlore.dev>
References: <498207@nixpkgs.nixlore.dev> <498207.patch.92498765b4b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498207#discussion_r2935808764
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tor.nix b/nixos/tests/tor.nix
> @@ -1,30 +1,467 @@
> [...]
> +    systemd.services.arti = {
> +      description = "Arti Tor Client";
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      environment.ARTI_FS_DISABLE_PERMISSION_CHECKS = "1";
> +

```suggestion
```

This line can be dropped, as `storage.permissions.dangerously_trust_everyone` (set above) already handles this. I've tested locally, and the test passes without this line.
