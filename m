From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hello: fix translations on FreeBSD
Date: Fri, 22 May 2026 17:12:49 +0000
Message-ID: <523088.patch.1e56caa34bb1@nixpkgs.nixlore.dev>
In-Reply-To: <523088@nixpkgs.nixlore.dev>
References: <523088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523088/commits/1e56caa34bb1f9ea0153a641bc8cfcc7ff30d50e
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hello/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/he/hello/package.nix b/pkgs/by-name/he/hello/package.nix
index e0b688917e46..3a9966200bf7 100644
--- a/pkgs/by-name/he/hello/package.nix
+++ b/pkgs/by-name/he/hello/package.nix
@@ -7,6 +7,7 @@
   testers,
   versionCheckHook,
   hello,
+  gettext,
   gnulib,
 }:
 
@@ -30,6 +31,10 @@ stdenv.mkDerivation (finalAttrs: {
     NIX_LDFLAGS = "-liconv";
   };
 
+  buildInputs = lib.optionals stdenv.hostPlatform.isFreeBSD [
+    gettext
+  ];
+
   doCheck = true;
 
   doInstallCheck = true;
