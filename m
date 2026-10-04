From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dynacat: init module
Date: Sun, 04 Oct 2026 20:17:10 +0000
Message-ID: <564403.rc4179155761@nixpkgs.nixlore.dev>
In-Reply-To: <564403.patch.9ad27931bb48@nixpkgs.nixlore.dev>
References: <564403@nixpkgs.nixlore.dev> <564403.patch.9ad27931bb48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564403#discussion_r4179155761
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dynacat.nix b/nixos/modules/services/web-apps/dynacat.nix
> @@ -0,0 +1,260 @@
> [...]
> +
> +      serviceConfig = {
> +        ExecStartPre =
> +          # Use "+" to run as root because the secrets may not be accessible to dynacat
> +          "+"
> +          + pkgs.writeShellScript "dynacat-start-pre" ''
> +            ${utils.genJqSecretsReplacementSnippet cfg.settings settingsFile}
> +            chown $USER ${settingsFile}

This is racy, please change umask accordingly.
