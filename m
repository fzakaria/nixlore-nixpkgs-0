From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xyce: support aarch64-linux, aarch64-darwin
Date: Fri, 09 Jan 2026 22:29:35 +0000
Message-ID: <478061.c3730795534@nixpkgs.nixlore.dev>
In-Reply-To: <478061@nixpkgs.nixlore.dev>
References: <478061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478061#issuecomment-3730795534
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…so this is awkward: while xyce builds and runs fine, xyce-parallel does not:

```
[ 97%] Linking CXX executable Xyce
[ 98%] Linking CXX executable TestGH19
[ 98%] Built target testMPI
[ 98%] Linking CXX executable DeviceInterfaceTest
[ 98%] Linking CXX executable TestIssue29
[ 98%] Linking CXX executable ADC_DACRunTest
[100%] Linking CXX executable testFFTInterface
[100%] Linking CXX executable testBlockLinearSystems
[100%] Built target testFFTInterface
[100%] Built target testBlockLinearSystems
[100%] Linking CXX executable testGenCoup
[100%] Built target Xyce
[100%] Built target TestGH19
[100%] Built target DeviceInterfaceTest
[100%] Linking CXX executable twoLevelNewtonLinearTran
[100%] Built target TestIssue29
[100%] Built target ADC_DACRunTest
[100%] Built target testGenCoup
[100%] Built target twoLevelNewtonLinearTran
buildPhase completed in 11 minutes 11 seconds
Running phase: checkPhase
Testing output is in /build/Xyce/build/Xyce_Test/Netlists/
ERROR: no valid Xyce executable found
```

I suppose I can mark xyce-parallel specifically broken on aarch64-linux unless you have an idea what this is about 😅
