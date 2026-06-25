From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freescout: init at 1.8.225
Date: Thu, 25 Jun 2026 16:34:07 +0000
Message-ID: <535307.rc3476024561@nixpkgs.nixlore.dev>
In-Reply-To: <535307.patch.026e7e0afc5c@nixpkgs.nixlore.dev>
References: <535307@nixpkgs.nixlore.dev> <535307.patch.026e7e0afc5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535307#discussion_r3476024561
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/freescout.nix b/nixos/modules/services/web-apps/freescout.nix
> @@ -0,0 +1,494 @@
> [...]
> +  allSecrets = lib.catAttrs "_secret" (lib.collect isSecret app_config);
> +
> +  configSetupScript = pkgs.writeShellScript "freescout-config-setup" ''
> +    set -o errexit -o pipefail -o nounset -o errtrace
> +    shopt -s inherit_errexit
> +    set -x
> +    PATH=${lib.makeBinPath [ pkgs.replace-secret ]}:$PATH
> +    cp ${configFile} "/tmp/raw.env";

We run that in PrivateTmp?
