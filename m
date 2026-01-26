From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minimal-bootstrap: Hook up with stdenv
Date: Mon, 26 Jan 2026 19:47:09 +0000
Message-ID: <479322.rc2729000277@nixpkgs.nixlore.dev>
In-Reply-To: <479322.rc2704141196@nixpkgs.nixlore.dev>
References: <479322@nixpkgs.nixlore.dev> <479322.rc2704141196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479322#discussion_r2729000277
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/patch-shebangs.nix b/pkgs/test/stdenv/patch-shebangs.nix
> @@ -213,9 +227,13 @@ let
>        (derivation {
>          name = "preserves-binary-data";
>          system = stdenv.buildPlatform.system;
> -        builder = "${earlyBash}/bin/bash";
> +        builder = "${lib.getExe earlyBash}";

Thanks, done!
