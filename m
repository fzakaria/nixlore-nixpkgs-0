From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lib4vex: fix version in code
Date: Tue, 28 Jul 2026 13:59:41 +0000
Message-ID: <546649.rc3666144003@nixpkgs.nixlore.dev>
In-Reply-To: <546649.patch.38c83a495d82@nixpkgs.nixlore.dev>
References: <546649@nixpkgs.nixlore.dev> <546649.patch.38c83a495d82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546649#discussion_r3666144003
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lib4vex/default.nix b/pkgs/development/python-modules/lib4vex/default.nix
> @@ -20,6 +21,14 @@ buildPythonPackage rec {
>      hash = "sha256-XH3Y2kbsJFR202F8bmcd3IWpgHS36W+ylDObtBFNFFg=";
>    };
>  
> +  patches = [
> +    # https://github.com/anthonyharrison/lib4vex/pull/7
> +    (fetchpatch {
> +      url = "https://github.com/anthonyharrison/lib4vex/commit/920134eaf7be17eb9fd36b6d486c3476d7e31e4a.patch";

That's a not merged commit, so we either need to vendor it or we use better substituteInPlace
