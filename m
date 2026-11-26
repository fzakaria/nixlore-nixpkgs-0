From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] freqtrade: init at 2026.10, init module
Date: Thu, 26 Nov 2026 18:26:53 +0000
Message-ID: <540082.c7200473832@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082#issuecomment-7200473832
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure of `haskellPackages.xgboost-haskell` on `x86_64-linux`:
```log
[...]
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Preprocessing library for xgboost-haskell-0.1.0.0...
Building library for xgboost-haskell-0.1.0.0...
[1 of 5] Compiling ML.DMLC.XGBoost.Exception ( src/ML/DMLC/XGBoost/Exception.hs, dist/build/ML/DMLC/XGBoost/Exception.o, dist/build/ML/DMLC/XGBoost/Exception.dyn_o )
[2 of 5] Compiling ML.DMLC.XGBoost.Foreign ( src/ML/DMLC/XGBoost/Foreign.hs, dist/build/ML/DMLC/XGBoost/Foreign.o, dist/build/ML/DMLC/XGBoost/Foreign.dyn_o )
src/ML/DMLC/XGBoost/Foreign.hs:24:1: warning: [8;;https://errors.haskell.org/messages/GHC-08585\GHC-085858;;\] [-Wmissing-methods]
    • No explicit associated type or default declaration for ‘PrimSize’
    • In the instance declaration for ‘PrimType (Ptr a)’
   |
24 | instance PrimType (Ptr a) where
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^...

[3 of 5] Compiling ML.DMLC.XGBoost.FFI ( src/ML/DMLC/XGBoost/FFI.hs, dist/build/ML/DMLC/XGBoost/FFI.o, dist/build/ML/DMLC/XGBoost/FFI.dyn_o )
src/ML/DMLC/XGBoost/FFI.hs:31:1: warning: [8;;https://errors.haskell.org/messages/GHC-08585\GHC-085858;;\] [-Wmissing-methods]
    • No explicit associated type or default declaration for ‘PrimSize’
    • In the instance declaration for ‘PrimType DMatrix’
   |
31 | instance PrimType DMatrix where
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^...

[4 of 5] Compiling ML.DMLC.XGBoost.Rabit.FFI ( src/ML/DMLC/XGBoost/Rabit/FFI.hs, dist/build/ML/DMLC/XGBoost/Rabit/FFI.o, dist/build/ML/DMLC/XGBoost/Rabit/FFI.dyn_o )
[5 of 5] Compiling ML.DMLC.XGBoost  ( src/ML/DMLC/XGBoost.hs, dist/build/ML/DMLC/XGBoost.o, dist/build/ML/DMLC/XGBoost.dyn_o )
[1 of 5] Compiling ML.DMLC.XGBoost.Exception ( src/ML/DMLC/XGBoost/Exception.hs, dist/build/ML/DMLC/XGBoost/Exception.p_o )
[2 of 5] Compiling ML.DMLC.XGBoost.Foreign ( src/ML/DMLC/XGBoost/Foreign.hs, dist/build/ML/DMLC/XGBoost/Foreign.p_o )
src/ML/DMLC/XGBoost/Foreign.hs:24:1: warning: [8;;https://errors.haskell.org/messages/GHC-08585\GHC-085858;;\] [-Wmissing-methods]
    • No explicit associated type or default declaration for ‘PrimSize’
    • In the instance declaration for ‘PrimType (Ptr a)’
   |
24 | instance PrimType (Ptr a) where
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^...

[3 of 5] Compiling ML.DMLC.XGBoost.FFI ( src/ML/DMLC/XGBoost/FFI.hs, dist/build/ML/DMLC/XGBoost/FFI.p_o )
src/ML/DMLC/XGBoost/FFI.hs:31:1: warning: [8;;https://errors.haskell.org/messages/GHC-08585\GHC-085858;;\] [-Wmissing-methods]
    • No explicit associated type or default declaration for ‘PrimSize’
    • In the instance declaration for ‘PrimType DMatrix’
   |
31 | instance PrimType DMatrix where
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^...

[4 of 5] Compiling ML.DMLC.XGBoost.Rabit.FFI ( src/ML/DMLC/XGBoost/Rabit/FFI.hs, dist/build/ML/DMLC/XGBoost/Rabit/FFI.p_o )
[5 of 5] Compiling ML.DMLC.XGBoost  ( src/ML/DMLC/XGBoost.hs, dist/build/ML/DMLC/XGBoost.p_o )
Preprocessing executable 'xgb-agaricus' for xgboost-haskell-0.1.0.0...
Building executable 'xgb-agaricus' for xgboost-haskell-0.1.0.0...
[1 of 1] Compiling Main             ( examples/agaricus.hs, dist/build/xgb-agaricus/xgb-agaricus-tmp/Main.o )
[2 of 2] Linking dist/build/xgb-agaricus/xgb-agaricus
/build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-6G2K0ar9Ree7KW6RsbE2kG.a(XGBoost.o):function xgboostzmhaskellzm0zi1zi0zi0zm6G2K0ar9Ree7KW6RsbE2kG_MLziDMLCziXGBoost_xgbTrain1_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zm6G2K0ar9Ree7KW6RsbE2kG_MLziDMLCziXGBoost_xgbTrain1_info+0x14b): error: undefined reference to 'RabitGetWorldSize'
/build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-6G2K0ar9Ree7KW6RsbE2kG.a(XGBoost.o):function xgboostzmhaskellzm0zi1zi0zi0zm6G2K0ar9Ree7KW6RsbE2kG_MLziDMLCziXGBoost_xgbTrain1_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zm6G2K0ar9Ree7KW6RsbE2kG_MLziDMLCziXGBoost_xgbTrain1_info+0x25f): error: undefined reference to 'RabitGetWorldSize'
/build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-6G2K0ar9Ree7KW6RsbE2kG.a(XGBoost.o):function xgboostzmhaskellzm0zi1zi0zi0zm6G2K0ar9Ree7KW6RsbE2kG_MLziDMLCziXGBoost_xgbTrain1_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zm6G2K0ar9Ree7KW6RsbE2kG_MLziDMLCziXGBoost_xgbTrain1_info+0x274): error: undefined reference to 'RabitVersionNumber'
/build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-6G2K0ar9Ree7KW6RsbE2kG.a(XGBoost.o):function xgboostzmhaskellzm0zi1zi0zi0zm6G2K0ar9Ree7KW6RsbE2kG_MLziDMLCziXGBoost_xgbTrain1_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zm6G2K0ar9Ree7KW6RsbE2kG_MLziDMLCziXGBoost_xgbTrain1_info+0x5d7): error: undefined reference to 'RabitGetWorldSize'
/build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-6G2K0ar9Ree7KW6RsbE2kG.a(XGBoost.o):function xgboostzmhaskellzm0zi1zi0zi0zm6G2K0ar9Ree7KW6RsbE2kG_MLziDMLCziXGBoost_xgbTrain1_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zm6G2K0ar9Ree7KW6RsbE2kG_MLziDMLCziXGBoost_xgbTrain1_info+0x5ec): error: undefined reference to 'RabitVersionNumber'
/build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-6G2K0ar9Ree7KW6RsbE2kG.a(FFI.o):function xgboostzmhaskellzm0zi1zi0zi0zm6G2K0ar9Ree7KW6RsbE2kG_MLziDMLCziXGBoostziFFI_zdwsaveRabitCheckpoint_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zm6G2K0ar9Ree7KW6RsbE2kG_MLziDMLCziXGBoostziFFI_zdwsaveRabitCheckpoint_info+0x2f): error: undefined reference to 'XGBoosterSaveRabitCheckpoint'
/build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-6G2K0ar9Ree7KW6RsbE2kG.a(FFI.o)(.text..LQ1lV_info+0xd3): error: undefined reference to 'XGBoosterLoadRabitCheckpoint'
collect2: error: ld returned 1 exit status
ghc-9.12.4.20261102: Uncaught exception ghc-9.12.4.20261102-4b59:GHC.Utils.Panic.GhcException:

`cc' failed in phase `Linker'. (Exit code: 1)

While handling `cc' failed in phase `Linker'. (Exit code: 1)

HasCallStack backtrace:
  throwIO, called at libraries/exceptions/src/Control/Monad/Catch.hs:347:12 in exceptions-0.10.12-2da1:Control.Monad.Catch
  throwM, called at libraries/exceptions/src/Control/Monad/Catch.hs:872:84 in exceptions-0.10.12-2da1:Control.Monad.Catch
  onException, called at compiler/GHC/Driver/Make.hs:3025:23 in ghc-9.12.4.20261102-4b59:GHC.Driver.Make

HasCallStack backtrace:
  throwIO, called at compiler/GHC/Utils/Panic.hs:183:23 in ghc-9.12.4.20261102-4b59:GHC.Utils.Panic
```
Details: https://github.com/NixOS/nixpkgs/pull/589675#issuecomment-7200157573
