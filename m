From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hickory-dns: Enable systemd and prometheus-metrics features
Date: Mon, 20 Apr 2026 15:45:40 +0000
Message-ID: <511575.rc3111898906@nixpkgs.nixlore.dev>
In-Reply-To: <511575.patch.c4561094b86e@nixpkgs.nixlore.dev>
References: <511575@nixpkgs.nixlore.dev> <511575.patch.c4561094b86e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511575#discussion_r3111898906
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hickory-dns.nix b/nixos/tests/hickory-dns.nix
> @@ -0,0 +1,270 @@
> +{ pkgs, lib, ... }:
> +
> +let
> +  cert = pkgs.runCommand "selfSignedCerts" { buildInputs = [ pkgs.openssl ]; } ''

```suggestion
  cert = pkgs.runCommand "selfSignedCerts" { nativeBuildInputs = [ pkgs.openssl ]; } ''
```
