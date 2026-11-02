From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixosTests.chromium: migrate to runTest, simplify, nspawn
Date: Mon, 02 Nov 2026 18:51:10 +0000
Message-ID: <580634.rc4446414471@nixpkgs.nixlore.dev>
In-Reply-To: <580634.patch.8753215a1aab@nixpkgs.nixlore.dev>
References: <580634@nixpkgs.nixlore.dev> <580634.patch.8753215a1aab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580634#discussion_r4446414471
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
> @@ -194,5 +195,8 @@ stdenv.mkDerivation {
>      inherit (chromium) upstream-info browser;
>      mkDerivation = chromium.mkChromiumDerivation;
>      inherit sandboxExecutableName;
> +    tests = {
> +      nixos = if ungoogled then nixosTests.ungoogled-chromium else nixosTests.chromium;

why is it called nixos? i would call it something else, e.g. standard or idk, but nix-build -A chromium.tests.nixos is weird imo
