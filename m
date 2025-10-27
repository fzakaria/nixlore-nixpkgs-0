From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Mon, 27 Oct 2025 21:20:18 +0000
Message-ID: <445672.rc2467116734@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2462013291@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2462013291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2467116734
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/iserv-proxy/default.nix b/pkgs/development/tools/haskell/iserv-proxy/default.nix
> @@ -0,0 +1,53 @@
> +{

> Maybe note in this file that the list of (non core) dependencies needs to be kept in sync with the noExternalInterpreter thingy in configuration-nix.nix

It is necessary but not sufficient. On windows  `network`  also depends on `temporary -> random -> splitmix` and when we add #451928 into the mix, since test suites insist on depending on TH for discovery, we get more guests at the party.
I still think what we want is building iserv-proxy from the original package set, and then making another package set *with* external-interpreter support instead of playing whack-a-mole with iserv-proxy build/test dependencies. 
Unless someone sees a simple way to do that, I'd rather not block this PR on it.
