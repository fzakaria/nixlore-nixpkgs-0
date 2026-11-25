From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] freqtrade: init at 2026.10, init module
Date: Wed, 25 Nov 2026 20:33:35 +0000
Message-ID: <540082.c7173851077@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082#issuecomment-7173851077
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merge conflicts resolved in https://github.com/NixOS/nixpkgs/compare/6c40696b98852a3beb3627ba2b926e6d6ff6bb9d...d1a1eca3fbf31c75781006e3944ae780b4306c0a
```sh
$ git range-diff 64b9720f33ac04c6a0bc53ea887b3e5c610a875f^..6c40696b98852a3beb3627ba2b926e6d6ff6bb9d 14a68c504879b0661e86e96e96b10143b9cf2467^..d1a1eca3fbf31c75781006e3944ae780b4306c0a
 1:  64b9720f33ac =  1:  14a68c504879 maintainers: add n0099
 2:  4b6e0e7252fc !  2:  46ef199b7869 python3Packages.ast-comments: init at 1.3.0
    @@ pkgs/top-level/python-packages.nix: self: super: with self; {
      
     +  ast-comments = callPackage ../development/python-modules/ast-comments { };
     +
    -   ast-grep-py = callPackage ../development/python-modules/ast-grep-py { };
    +   ast-grep-cli = callPackage ../development/python-modules/ast-grep-cli { };
      
    -   ast-serialize = callPackage ../development/python-modules/ast-serialize { };
    +   ast-grep-py = callPackage ../development/python-modules/ast-grep-py { };
 3:  ce102f0b538a =  3:  e21a4ba14b24 python3Packages.ccxt: init at 4.5.64
 4:  06ea87f7b51f =  4:  40a3ec493779 python3Packages.pycoingecko: init at 3.2.0
 5:  86fa604c2f9b =  5:  7d14a51a59e4 python3Packages.ta-lib: init at 0.6.8
 6:  2282f0b41195 =  6:  12bc7225b91b freqtrade: init at 2026.6
 7:  f3904c19a98c !  7:  5622cced4fd1 python3Packages.datasieve: init at 0.1.9
    @@ pkgs/development/python-modules/datasieve/default.nix (new)
      ## pkgs/top-level/python-packages.nix ##
     @@ pkgs/top-level/python-packages.nix: self: super: with self; {
      
    -   datashaper = callPackage ../development/python-modules/datashaper { };
    +   datashader = callPackage ../development/python-modules/datashader { };
      
    ++  datashaper = callPackage ../development/python-modules/datashaper { };
    ++
     +  datasieve = callPackage ../development/python-modules/datasieve { };
     +
        datasketch = callPackage ../development/python-modules/datasketch { };
 8:  5bd974cd78d8 !  8:  040e27f518f3 xgboost: 3.0.5 -> 3.3.0
    @@ Commit message
         disable tests that requires network and reading /sys/devices/system/node/has*
     
      ## pkgs/by-name/xg/xgboost/package.nix ##
    -@@ pkgs/by-name/xg/xgboost/package.nix: effectiveStdenv.mkDerivation rec {
    +@@ pkgs/by-name/xg/xgboost/package.nix: effectiveStdenv.mkDerivation (finalAttrs: {
        #   in \
        #   rWrapper.override{ packages = [ xgb ]; }"
        pname = lib.optionalString rLibrary "r-" + "xgboost";
     -  version = "3.0.5";
     +  version = "3.3.0";
      
    -   src = fetchFromGitHub {
    -     owner = "dmlc";
    +   strictDeps = true;
    +   __structuredAttrs = true;
    +@@ pkgs/by-name/xg/xgboost/package.nix: effectiveStdenv.mkDerivation (finalAttrs: {
          repo = "xgboost";
    -     tag = "v${version}";
    +     tag = "v${finalAttrs.version}";
          fetchSubmodules = true;
     -    hash = "sha256-khaD9gvKfUyWhkrIZXzGzKw/nfgeTcp9akCi5X3IORo=";
     +    hash = "sha256-rQ8mEU3OmGf17owxnsWzTBaUeXke/0bQRAXC9/LQM1I=";
        };
      
        nativeBuildInputs = [
    -@@ pkgs/by-name/xg/xgboost/package.nix: effectiveStdenv.mkDerivation rec {
    +@@ pkgs/by-name/xg/xgboost/package.nix: effectiveStdenv.mkDerivation (finalAttrs: {
                "ThreadGroup.TimerThread"
                "ThreadGroup.TimerThreadSimple"
              ];
    @@ pkgs/by-name/xg/xgboost/package.nix: effectiveStdenv.mkDerivation rec {
                "Approx.PartitionerColumnSplit"
                "BroadcastTest.Basic"
                "CPUHistogram.BuildHistColSplit"
    -@@ pkgs/by-name/xg/xgboost/package.nix: effectiveStdenv.mkDerivation rec {
    +@@ pkgs/by-name/xg/xgboost/package.nix: effectiveStdenv.mkDerivation (finalAttrs: {
                "QuantileHist.MultiPartitionerColumnSplit"
                "QuantileHist.PartitionerColumnSplit"
                "Stats.SampleMean"
    @@ pkgs/by-name/xg/xgboost/package.nix: effectiveStdenv.mkDerivation rec {
                "SimpleDMatrix.ColumnSplit"
                "TrackerAPITest.CAPI"
                "TrackerTest.AfterShutdown"
    -@@ pkgs/by-name/xg/xgboost/package.nix: effectiveStdenv.mkDerivation rec {
    +@@ pkgs/by-name/xg/xgboost/package.nix: effectiveStdenv.mkDerivation (finalAttrs: {
                "TrackerTest.GetHostAddress"
                "TrackerTest.Print"
                "VectorAllgatherV.Basic"
 9:  f879011f6710 =  9:  6b756e060542 python3Packages.stable-baselines3-contrib: init at 2.9.0
10:  f675e65d094a = 10:  49185c73a480 freqtrade: add params for requiring `optional-dependencies` of `pyproject.toml`
11:  6c40696b9885 ! 11:  d1a1eca3fbf3 nixos/freqtrade: init module
    @@ Commit message
      ## nixos/doc/manual/release-notes/rl-2611.section.md ##
     @@
      
    - - [CastSponsorSkip](https://github.com/gabe565/CastSponsorSkip/), skips YouTube sponsorships (and sometimes ads) on all local Google Cast devices.
    + - [MinusPod](https://github.com/ttlequals0/MinusPod), a self-hosted server that removes ads from podcasts before you ever hit play. Available as [services.minuspod](#opt-services.minuspod.enable).
      
     +- [freqtrade](https://github.com/freqtrade/freqtrade), a free and open source crypto trading bot written in Python. It is designed to support all major exchanges and be controlled via Telegram or webUI. It contains backtesting, plotting and money management tools as well as strategy optimization by machine learning. Available as [services.freqtrade](#opt-services.freqtrade.enable).
     +
      - [Stump](https://www.stumpapp.dev/), a free and open source comics, manga and digital book server with OPDS support. Available as [services.stump](#opt-services.stump.enable).
      
    - - [Freescout](https://freescout.net/), a free, open source Helpdesk and shared mailbox. Available as [services.freescout](#opt-services.freescout.enable).
    + - [P2Pool](https://github.com/SChernykh/p2pool), a decentralized mining pool for Monero. Available as [services.p2pool](#opt-services.p2pool.enable).
     
      ## nixos/modules/module-list.nix ##
     @@
    +   ./services/display-managers/sddm.nix
        ./services/editors/emacs.nix
    -   ./services/editors/haste.nix
        ./services/editors/infinoted.nix
     +  ./services/finance/freqtrade.nix
        ./services/finance/libeufin/bank.nix
```
