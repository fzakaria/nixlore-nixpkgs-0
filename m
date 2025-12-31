From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peerbanhelper: init at 9.2.3, add nixos module
Date: Wed, 31 Dec 2025 08:37:43 +0000
Message-ID: <471934.rc2655017803@nixpkgs.nixlore.dev>
In-Reply-To: <471934.rc2654987045@nixpkgs.nixlore.dev>
References: <471934@nixpkgs.nixlore.dev> <471934.rc2654987045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471934#discussion_r2655017803
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/peerbanhelper.nix b/nixos/modules/services/networking/peerbanhelper.nix
> @@ -0,0 +1,162 @@
> [...]
> +        PBH_NOGUI = "true";
> +        JDK_JAVA_OPTIONS = lib.concatStringsSep " " (
> +          [ "-Djna.tmpdir=/run/peerbanhelper/jna" ] ++ cfg.jvmOptions
> +        );
> +      }
> +      // cfg.environment;
> +
> +      serviceConfig = {

Should I remove `dataDir` `configDir` `logsDir` in `options.services.peerbanhelper`?
