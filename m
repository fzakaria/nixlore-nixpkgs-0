From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Thu, 01 Jan 2026 10:42:29 +0000
Message-ID: <475836.rc2656258442@nixpkgs.nixlore.dev>
In-Reply-To: <475836.rc2656250742@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev> <475836.rc2656250742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#discussion_r2656258442
X-GitHub-Login: eliasvasylenko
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

To elaborate on this ... the main reason I say this may be excessive is that this is really testing the library utility, not the radicle service packaging itself. Should every module which uses a utility test that the utility is behaving correctly? Surely not. But as per another comment the utility itself isn't actually tested ... and I wanted to make extra sure I'd not introduced any regressions
