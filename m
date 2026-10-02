From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.clr: do not define __noinline__ for host compilers
Date: Fri, 02 Oct 2026 01:14:31 +0000
Message-ID: <568812.c5943744046@nixpkgs.nixlore.dev>
In-Reply-To: <568812@nixpkgs.nixlore.dev>
References: <568812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568812#issuecomment-5943744046
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
+  ''
+  # HIP defines __noinline__ as an empty macro for host compilers, which breaks
+  # [[__gnu__::__noinline__]] in libstdc++ 16's <format>
+  # https://github.com/ROCm/rocm-systems/pull/12596
+  + ''
+    substituteInPlace hipamd/include/hip/amd_detail/host_defines.h \
+      --replace-fail $'#define __noinline__\n' ""
  '';
```
Confirmed this fixes the gcc16 build error with torch. I did not build the cmake changes.
