From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gs1200-exporter: init at 2.11.12
Date: Thu, 21 May 2026 07:04:07 +0000
Message-ID: <505127.rc3279270967@nixpkgs.nixlore.dev>
In-Reply-To: <505127.patch.cf53c7c9175d@nixpkgs.nixlore.dev>
References: <505127@nixpkgs.nixlore.dev> <505127.patch.cf53c7c9175d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505127#discussion_r3279270967
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/gs1200-exporter.nix b/nixos/modules/services/monitoring/gs1200-exporter.nix
> @@ -0,0 +1,141 @@
> [...]
> +in
> +{
> +  options.services.gs1200-exporter = {
> +    enable = lib.mkEnableOption "gs1200-exporter";
> +
> +    address = lib.mkOption {
> +      type = lib.types.str;
> +      default = "";

Don't set a default here, this way you don't need the assertion below.
