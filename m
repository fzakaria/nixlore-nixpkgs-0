From: "andreszb" <andreszb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dynacat: init module
Date: Wed, 07 Oct 2026 23:28:09 +0000
Message-ID: <564403.rc4213060959@nixpkgs.nixlore.dev>
In-Reply-To: <564403.rc4179155761@nixpkgs.nixlore.dev>
References: <564403@nixpkgs.nixlore.dev> <564403.rc4179155761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564403#discussion_r4213060959
X-GitHub-Login: andreszb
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

Added a umask 077. It was already covered by the systemd service unit but no longer depends on that. Let me know if this is does not address the concern.
