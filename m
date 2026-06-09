From: "Pim van Helvoirt" <pim.van.helvoirt@home.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: remove allowAliases from python interpreter.
Date: Tue, 09 Jun 2026 12:37:59 +0000
Message-ID: <529915.patch.5d51de061243@nixpkgs.nixlore.dev>
In-Reply-To: <529915@nixpkgs.nixlore.dev>
References: <529915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529915/commits/5d51de06124315b4f1a6d2fa6d1820325ef5ae3b
X-GitHub-Login: pimvh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When attempting to build the latest unstable I am hitting:
```
 error: attribute 'allowAliases' missing
 at «https://releases.nixos.org/nixos/unstable/nixos-26.11pre1011622.a799d3e3886d/nixexprs.tar.xz?narHash=sha256-G5B1h4sOH4DN/RZ85xYi6zPm2MHdOrNMeUmMslZ28Qs%3D»/pkgs/development/interpreters/python/default.nix:213:24:
```

Reviewing the docs at [https://nixos.org/manual/nixpkgs/stable/#opt-allowAliases](nixpkgs manual), it says:

Nixpkgs should not depend on aliases in its internal code
---
 pkgs/development/interpreters/python/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index d0ce29315a59..23fa474df1dc 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -210,7 +210,4 @@
       inherit passthruFun;
     };
   }
-  // lib.optionalAttrs config.allowAliases {
-    pypy39_prebuilt = throw "pypy 3.9 has been removed, use pypy 3.10 instead"; # Added 2025-01-03
-  }
 )
