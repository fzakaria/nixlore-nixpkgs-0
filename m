From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postfix: add sasl authentication tests
Date: Sun, 07 Sep 2025 19:58:40 +0000
Message-ID: <441019.rc2328824207@nixpkgs.nixlore.dev>
In-Reply-To: <441019.patch.2b50f4e4d59d@nixpkgs.nixlore.dev>
References: <441019@nixpkgs.nixlore.dev> <441019.patch.2b50f4e4d59d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441019#discussion_r2328824207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postfix.nix b/nixos/tests/postfix.nix
> @@ -72,11 +92,52 @@ import ./make-test-python.nix {
> [...]
> +            with smtplib.SMTP('${domain}') as smtp:
> +              smtp.ehlo()
> +              smtp.login("alice","foobar")
> +              smtp.quit()
> +          '';
> +
> +          authStarttls = pkgs.writeScriptBin "authStarttls" ''
> +            #!${pkgs.python3.interpreter}

```suggestion
          authStarttls = pkgs.writePython3Bin "authStarttls" { } ''
```
