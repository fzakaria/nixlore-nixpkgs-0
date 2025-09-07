From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postfix: add sasl authentication tests
Date: Sun, 07 Sep 2025 19:58:16 +0000
Message-ID: <441019.rc2328824084@nixpkgs.nixlore.dev>
In-Reply-To: <441019.patch.2b50f4e4d59d@nixpkgs.nixlore.dev>
References: <441019@nixpkgs.nixlore.dev> <441019.patch.2b50f4e4d59d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441019#discussion_r2328824084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postfix.nix b/nixos/tests/postfix.nix
> @@ -72,11 +92,52 @@ import ./make-test-python.nix {
>                smtp.sendmail('root@localhost', 'alice@localhost', 'Subject: Test SMTPS\n\nTest data.')
>                smtp.quit()
>            '';
> +
> +          auth = pkgs.writeScriptBin "auth" ''
> +            #!${pkgs.python3.interpreter}

```suggestion
          auth = pkgs.writePython3Bin "auth" { } ''
```
