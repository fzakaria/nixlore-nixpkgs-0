From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ghostfolio: init
Date: Thu, 12 Nov 2026 00:55:53 +0000
Message-ID: <583440.rc4544942495@nixpkgs.nixlore.dev>
In-Reply-To: <583440.patch.60ddd7d4ebe4@nixpkgs.nixlore.dev>
References: <583440@nixpkgs.nixlore.dev> <583440.patch.60ddd7d4ebe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583440#discussion_r4544942495
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ghostfolio.nix b/nixos/tests/ghostfolio.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  nodes.machine = {
> +    services.ghostfolio = {
> +      enable = true;
> +      settings = {
> +        JWT_SECRET_KEY = "test-jwt-secret";
> +        ACCESS_TOKEN_SALT = "test-access-token-salt";
> +      };

Could we also test environmentFiles?

```suggestion
      environmentFiles = [
        (pkgs.writeText "ghostfolio-test.env" ''
          JWT_SECRET_KEY=test-jwt-secret
          ACCESS_TOKEN_SALT=test-access-token-salt
        '')
      ];
```
