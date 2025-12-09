From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muon: use more `finalPackage`
Date: Tue, 09 Dec 2025 14:41:23 +0000
Message-ID: <469303.rc2602964307@nixpkgs.nixlore.dev>
In-Reply-To: <469303.rc2602932837@nixpkgs.nixlore.dev>
References: <469303@nixpkgs.nixlore.dev> <469303.rc2602932837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469303#discussion_r2602964307
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muon/package.nix b/pkgs/by-name/mu/muon/package.nix
> @@ -183,7 +182,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    # tests are run here in package tests, rather than enabling doCheck by
>    # default, to reduce the number of required dependencies.
> -  passthru.tests.test = (muon.overrideAttrs { pname = "muon-tests"; }).override {
> +  passthru.tests.test = (finalAttrs.finalPackage.overrideAttrs { pname = "muon-tests"; }).override {

Yes it doesn't pass eval, idk why ofborg still passes: https://logs.ofborg.org/?key=nixos/nixpkgs.469303&attempt_id=605c31ff-8464-4a51-99d5-c66d5da6b0ee
