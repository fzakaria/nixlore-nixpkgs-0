From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passless: init at 0.11.2
Date: Tue, 05 May 2026 17:23:30 +0000
Message-ID: <516879.rc3190319019@nixpkgs.nixlore.dev>
In-Reply-To: <516879.rc3189909945@nixpkgs.nixlore.dev>
References: <516879@nixpkgs.nixlore.dev> <516879.rc3189909945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516879#discussion_r3190319019
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/passless.nix b/nixos/modules/programs/passless.nix
> @@ -0,0 +1,74 @@
> [...]
> +    # From https://github.com/pando85/passless/blob/master/contrib/systemd/passless.service
> +    systemd.user.services.passless = {
> +      description = "Passless FIDO2 Software Authenticator";
> +      documentation = [ "https://github.com/pando85/passless" ];
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];
> +      wantedBy = [ "default.target" ];
> +      path = with pkgs; [ gnupg ];

No, good point
