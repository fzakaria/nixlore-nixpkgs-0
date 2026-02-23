From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/google-chrome: system-wide module
Date: Mon, 23 Feb 2026 20:21:32 +0000
Message-ID: <493396.rc2842896267@nixpkgs.nixlore.dev>
In-Reply-To: <493396.patch.1a06314fe1dd@nixpkgs.nixlore.dev>
References: <493396@nixpkgs.nixlore.dev> <493396.patch.1a06314fe1dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493396#discussion_r2842896267
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/google-chrome.nix b/nixos/modules/programs/google-chrome.nix
> @@ -0,0 +1,62 @@
> [...]
> +      description = "Chrome enterprise policies written to managed policies JSON.";
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    environment.etc."opt/chrome/policies/managed/nixos.json".text =

To be clear, this path is going to materialize as `/etc/opt/chrome/...`. Is that how it's supposed to be?
