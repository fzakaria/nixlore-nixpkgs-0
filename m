From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Fri, 24 Oct 2025 20:51:09 +0000
Message-ID: <445672.rc2461949920@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2426263997@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2426263997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2461949920
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/iserv-proxy/default.nix b/pkgs/development/tools/haskell/iserv-proxy/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  pname = "iserv-proxy";
> +  version = "9.3";
> +
> +  # https://github.com/stable-haskell/iserv-proxy/pull/1
> +  src = fetchFromGitHub {
> +    owner = "stable-haskell";
> +    repo = "iserv-proxy";
> +    rev = "a53c57c9a8d22a66a2f0c4c969e806da03f08c28";

Intentionally leaving that for later.
The commit after the pinned one adds a `network` upper bound that rules out our default version. Said bound was added to avoid a bug when running under wine which still needs more work on our end anyway.
