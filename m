From: "CUB3D" <CUB3D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/environment.memoryAllocator.provider: Building with scudo is broken
Date: Sat, 30 Aug 2025 23:45:59 +0000
Message-ID: <437368.c3239609891@nixpkgs.nixlore.dev>
In-Reply-To: <437368@nixpkgs.nixlore.dev>
References: <437368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437368#issuecomment-3239609891
X-GitHub-Login: CUB3D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to this, I tried to apply the suggested change above:
```diff
@@ -52,7 +52,7 @@ let
             or (throw "scudo not supported on ${pkgs.stdenv.hostPlatform.system}");
       in
       {
-        libPath = "${pkgs.llvmPackages.compiler-rt}/lib/linux/libclang_rt.scudo-${systemPlatform}.so";
+        libPath = "${pkgs.llvmPackages.compiler-rt}/lib/linux/libclang_rt.scudo_standalone-${systemPlatform}.so";
         description = ''
           A user-mode allocator based on LLVM Sanitizer’s CombinedAllocator,
           which aims at providing additional mitigations against heap based
```

and now get this warning appearing from most commands:

```
Scudo WARNING: found 3 unrecognized flag(s):
DeleteSizeMismatch=0:DeallocationTypeMismatch=0
DeallocationTypeMismatch=0
ZeroContents=1
```

I can't find any mentions of flag changes. This also seems to have broken the docker daemon, so this probably needs a more thorough fix or at least a change of flags
