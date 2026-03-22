From: "haras-unicorn" <haras-unicorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] security-ca: make ca bundle overrideable via internal option
Date: Sun, 22 Mar 2026 06:50:10 +0000
Message-ID: <501605.c4105682668@nixpkgs.nixlore.dev>
In-Reply-To: <501605@nixpkgs.nixlore.dev>
References: <501605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501605#issuecomment-4105682668
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What problem does that solve which cannot already be solved with lib.mkForce?

I can't use lib.mkForce on a read-only field.

I try setting it like so

```nix
        security.pki.caBundle = lib.mkForce "/etc/ssl/certs/ca-bundle.crt";
```

but i get this

```nix

       error: The option `nodes.machine.security.pki.caBundle' is read-only, but it's set multiple times. Definition values:
       - In `/nix/store/p38m1pqvxgh66fyrd1qfsgap4z6da1va-source/src/critical/openssl/nixpkgs.nix, via option flake.nixosModules.critical-openssl-nixpkgs': "/etc/ssl/certs/ca-bundle.crt"
       - In `/nix/store/sizirny50f893gx0gbivbqyys4fxghnq-source/nixos/modules/security/ca.nix': "/nix/store/2mcs9c3r0ja4gz250673nmmil1ji9wac-nss-cacert-3.117/etc/ssl/certs/ca-bundle.crt"
```
