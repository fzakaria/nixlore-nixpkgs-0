From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keycloak: support passing extra arguments to kc.sh build
Date: Thu, 01 Oct 2026 07:44:06 +0000
Message-ID: <562698.c5927057057@nixpkgs.nixlore.dev>
In-Reply-To: <562698@nixpkgs.nixlore.dev>
References: <562698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562698#issuecomment-5927057057
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ashhhleyyy I might be mistaken, but I think keycloak also reads build options from `keycloak.conf` in addition to the command line. So either of these probably works:

```nix
services.keycloak.settings."spi-x509cert-lookup--provider" = "rfc9440";
```
```nix
pkgs.keycloak.override {
  confFile = pkgs.writeText "keycloak.conf" ''
    spi-x509cert-lookup--provider=rfc9440
  '';
}
```
