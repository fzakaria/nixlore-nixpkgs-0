From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] D 2.112.1
Date: Sun, 01 Feb 2026 14:47:26 +0000
Message-ID: <479273.r3735826903@nixpkgs.nixlore.dev>
In-Reply-To: <479273@nixpkgs.nixlore.dev>
References: <479273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479273#pullrequestreview-3735826903
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Successfully tested a downstream project with e.g.

diff
```diff
@@@ -3,13 -3,13 +3,15 @@@
  
    inputs = {
      nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
++    nixpkgs-dmd.url = "github:jtbx-patches/nixpkgs/d-2.112.0";
      flake-utils.url = "github:numtide/flake-utils";
    };
  
--  outputs = { self, nixpkgs, flake-utils }:
++  outputs = { self, nixpkgs, nixpkgs-dmd, flake-utils }:
      flake-utils.lib.eachDefaultSystem (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
++        dmd = nixpkgs-dmd.legacyPackages.${system}.dmd;
  
          # Build the postgres integration test executable
          postgresTestBin = pkgs.buildDubPackage {
@@@ -18,6 -18,6 +20,7 @@@
            src = self;
            dubLock = ./dub-lock.json;
            dubBuildFlags = [ "--config=postgres-integration" ];
++          compiler = dmd;
            installPhase = ''
              runHook preInstall
              mkdir -p $out/bin
@@@ -33,6 -33,6 +36,7 @@@
            src = self;
            dubLock = ./dub-lock.json;
            dubBuildFlags = [ "--config=sqlite-integration" ];
++          compiler = dmd;
            buildInputs = [ pkgs.sqlite ];
            installPhase = ''
              runHook preInstall
@@@ -50,12 -50,12 +54,13 @@@
              src = self;
  
              dubLock = ./dub-lock.json;
++            compiler = dmd;
  
              # Run unit tests instead of building
              buildPhase = ''
                runHook preBuild
                echo "=== Running D unit tests ==="
--              dub test --compiler=ldc2 --config=library
++              dub test --compiler=dmd --config=library
                runHook postBuild
              '';
  
@@@ -118,7 -118,7 +123,7 @@@
  
          devShells.default = pkgs.mkShell {
            buildInputs = [
--            pkgs.ldc
++            dmd
              pkgs.postgresql
              pkgs.curl
              pkgs.sqlite
```

Reviewed-by: CyberShadow <CyberShadow@users.noreply.github.com>
