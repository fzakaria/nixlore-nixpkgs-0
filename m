From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Move all stdenv lookups out of mkDerivation
Date: Fri, 22 Aug 2025 13:16:52 +0000
Message-ID: <431756.rc2293711024@nixpkgs.nixlore.dev>
In-Reply-To: <431756.rc2270557996@nixpkgs.nixlore.dev>
References: <431756@nixpkgs.nixlore.dev> <431756.rc2270557996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431756#discussion_r2293711024
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -484,16 +542,14 @@ let
>                  # suffix. But we have some weird ones with run-time deps that are
>                  # just used for their side-affects. Those might as well since the
>                  # hash can't be the same. See #32986.
> -                hostSuffix = optionalString (
> -                  stdenv.hostPlatform != stdenv.buildPlatform && !dontAddHostSuffix

Yes, there was no point in calculating it for each derivation.
