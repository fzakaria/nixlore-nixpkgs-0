From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Sun, 11 Jan 2026 04:29:59 +0000
Message-ID: <475836.rc2679220764@nixpkgs.nixlore.dev>
In-Reply-To: <475836.rc2656250742@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev> <475836.rc2656250742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#discussion_r2679220764
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/radicle.nix b/nixos/tests/radicle.nix
> @@ -58,165 +64,192 @@ let
> [...]
> -          httpd = {
> -            enable = true;
> -            nginx = {
> -              serverName = seed-tls-certs.domain;
> -              addSSL = true;
> -              sslCertificate = seed-tls-certs.${seed-tls-certs.domain}.cert;
> -              sslCertificateKey = seed-tls-certs.${seed-tls-certs.domain}.key;
> +  makeRadicleTest =

I understand you want to avoid regression, but I agree with you that this is excessive. IMHO it's much cleaner to have the credential machinery tested in a dedicated test.
I guess it would belong in `pkgs/test/systemd/nixos/default.nix`.
