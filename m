From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: tunnel improvements
Date: Wed, 24 Sep 2025 17:26:01 +0000
Message-ID: <445820.rc2376511419@nixpkgs.nixlore.dev>
In-Reply-To: <445820.rc2376478667@nixpkgs.nixlore.dev>
References: <445820@nixpkgs.nixlore.dev> <445820.rc2376478667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445820#discussion_r2376511419
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -106,10 +106,6 @@ let
>          description = "Number of ElGamal/AES tags to send.";
>          default = 40;
>        };
> -      destination = mkOption {

tbh, I don't know why it was added in the common in the first place. Looking at the docs it shouldn't be used anyhow by i2pd, so defining it for incoming tunnels should do nothing. So just removing it will result in build error if somebody defined it, but it should be just removed from the user config as well, so should be fine?
