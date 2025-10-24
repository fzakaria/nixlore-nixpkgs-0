From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Fri, 24 Oct 2025 03:40:46 +0000
Message-ID: <440052.rc2458663151@nixpkgs.nixlore.dev>
In-Reply-To: <440052.rc2457036264@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.rc2457036264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2458663151
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/concourse/worker.nix b/nixos/modules/services/continuous-integration/concourse/worker.nix
> @@ -0,0 +1,224 @@
> [...]
> +    auto-restart = lib.mkOption {
> +      type = lib.types.bool;
> +      default = true;
> +      description = "Automatically restart failed servers";
> +    };
> +    tag = lib.mkOption {
> +      type = lib.types.nullOr lib.types.str;
> +      default = null;

No. This is just an optional name for this worker. Having `null` here means the worker will have no name.
