From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-channel: move stale-channel warning to preSwitchChecks
Date: Wed, 03 Jun 2026 20:01:35 +0000
Message-ID: <527658.rc3351509141@nixpkgs.nixlore.dev>
In-Reply-To: <527658.rc3351476579@nixpkgs.nixlore.dev>
References: <527658@nixpkgs.nixlore.dev> <527658.rc3351476579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527658#discussion_r3351509141
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix-channel/pre-switch-check.sh b/nixos/modules/config/nix-channel/pre-switch-check.sh
> @@ -1,4 +1,6 @@
> -# shellcheck shell=bash

No, the pre-switch checks are passed through `writeShellApplication` which calls shellcheck and adds a proper she-bang that let's shellcheck detect the shell. This is also why the separate test is no longer needed, the script now gets checked at build-time.
