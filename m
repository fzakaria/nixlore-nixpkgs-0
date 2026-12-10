From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lk-jwt-service: migrate to rfc42-style options
Date: Thu, 10 Dec 2026 11:32:29 +0000
Message-ID: <597271.rc4871605709@nixpkgs.nixlore.dev>
In-Reply-To: <597271.rc4818109634@nixpkgs.nixlore.dev>
References: <597271@nixpkgs.nixlore.dev> <597271.rc4818109634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597271#discussion_r4871605709
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -46,16 +98,13 @@ in
> [...]
> -      after = [ "network-online.target" ];
> -      environment = {
> -        LIVEKIT_URL = cfg.livekitUrl;
> -        LIVEKIT_JWT_BIND = ":${toString cfg.port}";
> -        LIVEKIT_KEY_FILE = "/run/credentials/lk-jwt-service.service/livekit-secrets";
> -      };
> +
> +      environment = cfg.environment // credentialsEnvLoad // credentialsEnvImport;

Modules don't generally have to be bulletproof. If someone does a config bubu, that is on them.
