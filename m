From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Thu, 01 Jan 2026 10:29:59 +0000
Message-ID: <475836.rc2656250742@nixpkgs.nixlore.dev>
In-Reply-To: <475836.patch.914bb2e6dbe2@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev> <475836.patch.914bb2e6dbe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#discussion_r2656250742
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

Making this a function so that I can run multiple versions of the test has ruined the formatting unfortunately. It may also be excessive to add this test, I expect coverage must be balanced against build/CI times and I haven't contributed much so I don't have a feel for this.

The test is now parametric in whether the private key file is encrypted
