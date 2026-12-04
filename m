From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lk-jwt-service: migrate to rfc42-style options
Date: Fri, 04 Dec 2026 10:54:26 +0000
Message-ID: <597271.rc4798838640@nixpkgs.nixlore.dev>
In-Reply-To: <597271.patch.c40b95e5bb84@nixpkgs.nixlore.dev>
References: <597271@nixpkgs.nixlore.dev> <597271.patch.c40b95e5bb84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597271#discussion_r4798838640
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -6,38 +6,103 @@
> [...]
> +  imports = [
> +    (mkRenamedOptionModule
> +      [ "services" "lk-jwt-service" "port" ]
> +      [ "services" "lk-jwt-service" "environment" "LIVEKIT_JWT_PORT" ]
> +    )
> +    (mkRenamedOptionModule
> +      [ "services" "lk-jwt-service" "keyFile" ]
> +      [ "services" "lk-jwt-service" "environment" "LIVEKIT_KEY_FILE" ]

```suggestion
      [ "services" "lk-jwt-service" "credentials" "LIVEKIT_KEY_FILE" ]
```
