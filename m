From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kvrocks: add automatic backup support
Date: Sun, 30 Aug 2026 15:46:10 +0000
Message-ID: <553311.rc3889805676@nixpkgs.nixlore.dev>
In-Reply-To: <553311.rc3845336403@nixpkgs.nixlore.dev>
References: <553311@nixpkgs.nixlore.dev> <553311.rc3845336403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553311#discussion_r3889805676
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kvrocks-backup.nix b/nixos/tests/kvrocks-backup.nix
> @@ -0,0 +1,87 @@
> +{ lib, pkgs, ... }:
> +
> +{
> +  name = "kvrocks-backup";
> +  meta.maintainers = with lib.maintainers; [ xyenon ];
> +
> +  nodes.machine = {

The nspawn containers need to run sequentially because their `kvrocks` users map to the same host UID, so concurrent instances share `LimitNPROC`.
