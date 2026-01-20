From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stalwart-mail: rename to stalwart; nixos/stalwart-mail: move to stalwart
Date: Tue, 20 Jan 2026 21:58:02 +0000
Message-ID: <481815.rc2710218047@nixpkgs.nixlore.dev>
In-Reply-To: <481815.patch.12c3b561df35@nixpkgs.nixlore.dev>
References: <481815@nixpkgs.nixlore.dev> <481815.patch.12c3b561df35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481815#discussion_r2710218047
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart.nix b/nixos/modules/services/mail/stalwart.nix
> @@ -48,18 +53,18 @@ in
>  
>      dataDir = lib.mkOption {
>        type = lib.types.path;
> -      default = "/var/lib/stalwart-mail";
> +      default = "/var/lib/stalwart";

This is a dangerous change and needs to be guarded by checking `stateVersion`. Otherwise all instances of stalwart-mail that currently exist will fail to find their current data directory and instead see a new empty one.

(installations using sqlite will then be broken)
