From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freescout: init at 1.8.225
Date: Thu, 25 Jun 2026 16:55:59 +0000
Message-ID: <535307.rc3476158464@nixpkgs.nixlore.dev>
In-Reply-To: <535307.rc3476008228@nixpkgs.nixlore.dev>
References: <535307@nixpkgs.nixlore.dev> <535307.rc3476008228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535307#discussion_r3476158464
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/freescout.nix b/nixos/modules/services/web-apps/freescout.nix
> @@ -0,0 +1,494 @@
> [...]
> +in
> +{
> +  options.services.freescout = with lib; {
> +    enable = mkEnableOption "FreeScout helpdesk application";
> +
> +    package = mkPackageOption pkgs "freescout" { };
> +
> +    phpPackage = mkOption {

When users deliberately use an older version, they may require an older / specific PHP version.
And whilst I am not sure how difficult it is to use freescout modules in the current setup (I don't do that), they may introduce stricter requirements for the PHP version.
