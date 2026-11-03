From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixosTests.chromium: migrate to runTest, simplify, nspawn
Date: Tue, 03 Nov 2026 14:42:34 +0000
Message-ID: <580634.rc4456190783@nixpkgs.nixlore.dev>
In-Reply-To: <580634.rc4446414471@nixpkgs.nixlore.dev>
References: <580634@nixpkgs.nixlore.dev> <580634.rc4446414471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580634#discussion_r4456190783
X-GitHub-Login: emilylange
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

This just comes down to personal preference. A bunch of `passthru.tests` in nixpkgs are called `nixos`. And in this particular instance I like `passthru.tests.nixos` better than `passthru.tests.chromium` you suggested.
