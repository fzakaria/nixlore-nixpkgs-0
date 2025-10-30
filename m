From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.overriding: refactor and allow non-bool expected value
Date: Thu, 30 Oct 2025 18:38:04 +0000
Message-ID: <456848.rc2479150651@nixpkgs.nixlore.dev>
In-Reply-To: <456848.rc2477947491@nixpkgs.nixlore.dev>
References: <456848@nixpkgs.nixlore.dev> <456848.rc2477947491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456848#discussion_r2479150651
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
> @@ -309,14 +309,34 @@ let
> [...]
> -stdenvNoCC.mkDerivation {
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  __structuredAttrs = true;
>    name = "test-overriding";
> -  passthru = { inherit tests; };
> +  passthru = {
> +    inherit tests;
> +    failures = lib.runTests (finalAttrs.passthru.tests // { tests = lib.attrNames tests; });

If there's precedent for `failures = runTests` elsewhere, then I'm fine with having it. It just felt (feels) like a bit of an odd pattern.
