From: "JacoMalan1" <JacoMalan1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/p2pool: init module
Date: Thu, 09 Oct 2025 06:11:11 +0000
Message-ID: <427723.rc2415667914@nixpkgs.nixlore.dev>
In-Reply-To: <427723.rc2414485571@nixpkgs.nixlore.dev>
References: <427723@nixpkgs.nixlore.dev> <427723.rc2414485571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427723#discussion_r2415667914
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/p2pool.nix b/nixos/modules/services/networking/p2pool.nix
> @@ -0,0 +1,285 @@
> [...]
> +      after = [
> +        "network.target"
> +        "monero.service"
> +        "system-modules-load.target"
> +      ];
> +      wants = [
> +        "network.target"
> +        "monero.service"

Yeah, this is a slight oversight. P2Pool is able to work without a locally running Monero node. I'll fix this in a moment.
