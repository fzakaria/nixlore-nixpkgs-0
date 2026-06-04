From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: add option to use hyperscan or vectorscan
Date: Thu, 04 Jun 2026 07:20:09 +0000
Message-ID: <443372.c4619915814@nixpkgs.nixlore.dev>
In-Reply-To: <443372@nixpkgs.nixlore.dev>
References: <443372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443372#issuecomment-4619915814
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the hyperscan option is no more in `nixos.26.05`. Work-around is 
```nix
  nixpkgs.overlays = [(final: prev: {
    rspamd = prev.rspamd.overrideAttrs (prevAttrs: {
      buildInputs = [ final.hyperscan ] ++ prevAttrs.buildInputs;
    });
  )];
```
I also tried building vectorscan with the SIMDe backend but it fails to build for some reason, on
both nixpkgs version of vectorscan
```nix
      vectorscan = prev.vectorscan.overrideAttrs (prevAttrs: {
        buildInputs = prevAttrs.buildInputs ++ [
          final.simde
        ];
        cmakeFlags = prevAttrs.cmakeFlags ++ [
          (lib.cmakeFeature "SIMDE_BACKEND" "On")
        ];
      });
```
and the current git head (using their own revision of simde):
```nix
      vectorscan = prev.vectorscan.overrideAttrs (prevAttrs: {
        src = prevAttrs.src.override{
          fetchSubmodules = true;
          rev = "5b9c4e5678fb4e5669ec7f436ff84e5e88b4e84b";
          hash = "sha256-08Z9nvQ17eIvsMot0D2mxkl410fWQiX8suX5Hjo4UTI=";
        };
        cmakeFlags = prevAttrs.cmakeFlags ++ [
          (lib.cmakeFeature "BUILD_SIMDE_BACKEND" "On")
        ];
      });
```
Error just says:
```
[ 80%] Built target hs_compile_shared
make: *** [Makefile:136: all] Error 2
```
Probably need to enable some debug logs to get more info.
