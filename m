From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/tests/prometheus-exporters: migrate to nspawn
Date: Sun, 14 Jun 2026 12:47:28 +0000
Message-ID: <531599.rc3409554256@nixpkgs.nixlore.dev>
In-Reply-To: <531599.patch.eb28079d8764@nixpkgs.nixlore.dev>
References: <531599@nixpkgs.nixlore.dev> <531599.patch.eb28079d8764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531599#discussion_r3409554256
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
> @@ -2165,13 +2161,14 @@ lib.mapAttrs (
>      { pkgs, lib, ... }:
>      let
>        testConfig = testConfigFun { inherit pkgs lib; };
> -      nodeName = testConfig.nodeName or exporter;
> +      testBackend = testConfig.testBackend or "containers";
> +      nodeName = "machine";

Note that this was renamed for two reasons:
- containers generate interface names based on the test hostname, which may not exceed 15 chars in total
- grepping for the service, when every line contains the service name is bonkers (this is with nom)
