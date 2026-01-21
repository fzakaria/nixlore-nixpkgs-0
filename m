From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: 2.0-unstable-2025-03-01 -> 26Q1
Date: Wed, 21 Jan 2026 16:37:29 +0000
Message-ID: <477789.c3779503254@nixpkgs.nixlore.dev>
In-Reply-To: <477789@nixpkgs.nixlore.dev>
References: <477789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477789#issuecomment-3779503254
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The build fails on darwin with:

Not running checks on Darwin is not enough, building the tests has to be disabled too:
```
   cmakeFlags = [
-    (lib.cmakeBool "ENABLE_TESTS" true)
+    # Disable tests on Darwin to avoid discovery timeouts during build
+    (lib.cmakeBool "ENABLE_TESTS" (!stdenv.hostPlatform.isDarwin))
     (lib.cmakeBool "USE_SYSTEM_BOOST" true)
```
I just pushed this out.

And please note that the relaxed sandbox above worked.
