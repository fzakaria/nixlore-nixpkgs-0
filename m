From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/beesd: service start fails with: `line 18: realpath: command not found`
Date: Thu, 20 Nov 2025 14:40:21 +0000
Message-ID: <463320.c3558408316@nixpkgs.nixlore.dev>
In-Reply-To: <463320@nixpkgs.nixlore.dev>
References: <463320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463320#issuecomment-3558408316
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is your service trying to fire `/sbin/beesd`? It's not supposed to as far as I can tell. What does your configuration look like? How did you configure the beesd service?

The NixOS module is configured to use `bees-service-wrapper`:
https://github.com/NixOS/nixpkgs/blob/4c8cdd5b1a630e8f72c9dd9bf582b1afb3127d2c/nixos/modules/services/misc/bees.nix#L119

This binary is defined in `pkgs.bees` and is wrapped with the necessary packages to update its PATH:
https://github.com/NixOS/nixpkgs/blob/4c8cdd5b1a630e8f72c9dd9bf582b1afb3127d2c/pkgs/by-name/be/bees/package.nix#L52
