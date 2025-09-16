From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radicle-ci-broker: init at 0.21.0, radicle-native-ci: init at 0.11.1
Date: Tue, 16 Sep 2025 09:48:06 +0000
Message-ID: <436583.rc2351728750@nixpkgs.nixlore.dev>
In-Reply-To: <436583.patch.125dc2330e84@nixpkgs.nixlore.dev>
References: <436583@nixpkgs.nixlore.dev> <436583.patch.125dc2330e84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436583#discussion_r2351728750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/radicle/ci-broker.nix b/nixos/modules/services/continuous-integration/radicle/ci-broker.nix
> @@ -0,0 +1,258 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = config.services.radicle.enable;
> +        message = "radicle-ci-broker requires a local radicle node to be running.";
> +      }
> +    ];

Why not set services.radicle.enable to true instead? Does it require configuration?
