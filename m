From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oink: update service options to pass secrets via file
Date: Fri, 07 Nov 2025 19:47:12 +0000
Message-ID: <457573.rc2505226261@nixpkgs.nixlore.dev>
In-Reply-To: <457573.rc2496242945@nixpkgs.nixlore.dev>
References: <457573@nixpkgs.nixlore.dev> <457573.rc2496242945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457573#discussion_r2505226261
X-GitHub-Login: Stunkymonkey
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

 oh yeah. you are right. `readFile` would be a very bad idea.

please take same same code you presented.  just wanted you to consider the `environment` var.
