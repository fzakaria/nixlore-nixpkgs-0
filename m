From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.cudnn-frontend: 1.9.0 -> 1.16.0
Date: Tue, 25 Nov 2025 13:36:22 +0000
Message-ID: <464779.rc2560023476@nixpkgs.nixlore.dev>
In-Reply-To: <464779.rc2559939514@nixpkgs.nixlore.dev>
References: <464779@nixpkgs.nixlore.dev> <464779.rc2559939514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464779#discussion_r2560023476
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
> @@ -106,6 +98,8 @@ backendStdenv.mkDerivation (finalAttrs: {
>      nlohmann_json
>    ];
>  
> +  # TODO(@connorbaker): I'm using this incorrectly to build the executables which would allow us to test functionality,
> +  # rather than to indicate the checkPhase will actually run.

The tests should be built unconditionally since they're put in separate outputs and won't bloat the main closure. They should be run elsewhere (like in `cudaPackages.tests.cudnn-frontend.*`) -- I was conditioning on `doCheck` before I landed on the `passthru.{testers,tests}` pattern because I wasn't sure how I'd write a custom `checkPhase` which wrapped all the various test binaries and ran them.
