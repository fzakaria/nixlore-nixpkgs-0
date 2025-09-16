From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radicle-ci-broker: init at 0.21.0, radicle-native-ci: init at 0.11.1
Date: Tue, 16 Sep 2025 16:38:31 +0000
Message-ID: <436583.rc2353077099@nixpkgs.nixlore.dev>
In-Reply-To: <436583.rc2351728750@nixpkgs.nixlore.dev>
References: <436583@nixpkgs.nixlore.dev> <436583.rc2351728750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436583#discussion_r2353077099
X-GitHub-Login: Defelo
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

Yes, it does. The ci broker only runs on repos the local radicle node is already seeding, so you need to configure the node manually anyway.
