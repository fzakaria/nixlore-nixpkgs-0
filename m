From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: fix segfaults and test timeout on darwin
Date: Sun, 26 Jul 2026 17:30:07 +0000
Message-ID: <545925.c5084599742@nixpkgs.nixlore.dev>
In-Reply-To: <545925@nixpkgs.nixlore.dev>
References: <545925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545925#issuecomment-5084599742
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting data point before I try `NTL_TLS_HACK=off`. If I force the linker to be aware of ntl, the build succeeds for me with threading in the ntl library. I have attempted a crude workaround of this kind:

```
+  env =
+    lib.optionalAttrs stdenv.cc.isClang {
+      # code tries to assign a unsigned long to an int in an initialized list
+      # leading to this error.
+      # https://github.com/sagemath/sage/pull/39249
+      NIX_CFLAGS_COMPILE = "-Wno-error=c++11-narrowing-const-reference";
+    }
+    // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+      # Crude Darwin workaround: force direct NTL linkage so bundles that
+      # inline RR::prec do not rely on transitive TLS symbol resolution.
+      NIX_LDFLAGS = "-L${ntl}/lib -lntl";
+    };
```

But perhaps it can be made more precise into a patch of the upstream sources so that meson and ninja build propagates ntl dependency to the darwin linker.
