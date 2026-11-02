From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixosTests.chromium: migrate to runTest, simplify, nspawn
Date: Mon, 02 Nov 2026 17:20:48 +0000
Message-ID: <580634.rc4445472892@nixpkgs.nixlore.dev>
In-Reply-To: <580634.rc4445031109@nixpkgs.nixlore.dev>
References: <580634@nixpkgs.nixlore.dev> <580634.rc4445031109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580634#discussion_r4445472892
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
> @@ -194,5 +195,6 @@ stdenv.mkDerivation {
>      inherit (chromium) upstream-info browser;
>      mkDerivation = chromium.mkChromiumDerivation;
>      inherit sandboxExecutableName;
> +    tests = if ungoogled then nixosTests.ungoogled-chromium else nixosTests.chromium;

Whoops, good catch
