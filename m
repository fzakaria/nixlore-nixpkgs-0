From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] glib: use LLD on Darwin to work around ld64 hardening issue
Date: Sun, 28 Jun 2026 16:45:01 +0000
Message-ID: <536363.patch.5f0885364435@nixpkgs.nixlore.dev>
In-Reply-To: <536363@nixpkgs.nixlore.dev>
References: <536363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536363/commits/5f08853644352cc04d2b75f967583e621d22bff6
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glib/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
index cf554d53e403..ab72587c7b56 100644
--- a/pkgs/by-name/gl/glib/package.nix
+++ b/pkgs/by-name/gl/glib/package.nix
@@ -24,6 +24,8 @@
   gi-docgen,
   # use util-linuxMinimal to avoid circular dependency (util-linux, systemd, glib)
   util-linuxMinimal ? null,
+  # TODO: Clean up on `staging`.
+  llvmPackages,
   buildPackages,
 
   # this is just for tests (not in the closure of any regular package)
@@ -210,6 +212,10 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withDtrace [
     systemtap' # for dtrace
+  ]
+  # TODO: Clean up on `staging`.
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    llvmPackages.lld
   ];
 
   propagatedBuildInputs = [
@@ -253,6 +259,13 @@ stdenv.mkDerivation (finalAttrs: {
       "-DG_DISABLE_CAST_CHECKS"
     ];
     DETERMINISTIC_BUILD = 1;
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    # Work around ld64 hardening issue.
+    #
+    # TODO: Clean up on `staging`.
+    CC_LD = "lld";
+    OBJC_LD = "lld";
   };
 
   postPatch = ''
