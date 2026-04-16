From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: use configuration file instead of scattered env vars
Date: Thu, 16 Apr 2026 19:35:07 +0000
Message-ID: <510385.rc3095861344@nixpkgs.nixlore.dev>
In-Reply-To: <510385.patch.f1bcb6173122@nixpkgs.nixlore.dev>
References: <510385@nixpkgs.nixlore.dev> <510385.patch.f1bcb6173122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510385#discussion_r3095861344
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
> @@ -111,17 +102,8 @@ let
> [...]
> -          --set vmStartScripts "''${vmStartScripts[*]}" \
> -          --set vmNames "''${vmNames[*]}" \
> -          --set containerStartScripts "''${containerStartScripts[*]}" \
> -          --set containerNames "''${containerNames[*]}" \
> -          --set testScript "$out/test-script" \
> -          --set globalTimeout "${toString config.globalTimeout}" \
> -          --set vlans '${toString vlans}' \
> -          --set logLevel "${config.logLevel}" \

The log level was removed here. Do you intend to set this via env var now instead of via nix?
