From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oink: update service options to pass secrets via file
Date: Thu, 06 Nov 2025 08:35:58 +0000
Message-ID: <457573.rc2498013469@nixpkgs.nixlore.dev>
In-Reply-To: <457573.rc2496242945@nixpkgs.nixlore.dev>
References: <457573@nixpkgs.nixlore.dev> <457573.rc2496242945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457573#discussion_r2498013469
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/oink.nix b/nixos/modules/services/networking/oink.nix
> @@ -79,12 +81,29 @@ in
> [...]
>        wantedBy = [ "multi-user.target" ];
> -      script = "${cfg.package}/bin/oink -c ${oinkConfig}";
> +      script =
> +        lib.optionalString (cfg.apiKeyFile != null) "OINK_OVERRIDE_APIKEY=\"$(cat ${cfg.apiKeyFile})\" "
> +        + lib.optionalString (
> +          cfg.secretApiKeyFile != null
> +        ) "OINK_OVERRIDE_SECRETAPIKEY=\"$(cat ${cfg.secretApiKeyFile})\" "
> +        + "${cfg.package}/bin/oink -c ${oinkConfig}";

isn't `builtins.readFile` run at compile/build time? which wouldnt work as the file might not exist yet, and also this way it would end up in the /nix/ world readable anyway?
