From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/limesurvey: nginx support
Date: Sun, 05 Oct 2025 19:26:17 +0000
Message-ID: <448680.rc2404629248@nixpkgs.nixlore.dev>
In-Reply-To: <448680.rc2404519942@nixpkgs.nixlore.dev>
References: <448680@nixpkgs.nixlore.dev> <448680.rc2404519942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448680#discussion_r2404629248
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/limesurvey.nix b/nixos/modules/services/web-apps/limesurvey.nix
> @@ -241,191 +280,122 @@ in
> [...]
> +      };
> +
> +      systemd.services.phpfpm-limesurvey.serviceConfig = {
> +        ExecStartPre = pkgs.writeShellScript "limesurvey-phpfpm-exec-pre" ''
> +          cp -f "''${CREDENTIALS_DIRECTORY}"/encryption_key "${stateDir}/credentials/encryption_key"
> +          chown ${user}:${group} "${stateDir}/credentials/encryption_key"
> +          cp -f "''${CREDENTIALS_DIRECTORY}"/encryption_nonce "${stateDir}/credentials/encryption_nonce"
> +          chown ${user}:${group} "${stateDir}/credentials/encryption_nonce"

No idea, tihs was here before and didn't fail for us so far.
