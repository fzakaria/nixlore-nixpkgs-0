From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mruby: apply patch for CVE-2025-7207
Date: Fri, 10 Oct 2025 20:40:30 +0000
Message-ID: <450791.patch.4d9e5f64b7a7@nixpkgs.nixlore.dev>
In-Reply-To: <450791@nixpkgs.nixlore.dev>
References: <450791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450791/commits/4d9e5f64b7a7a56aa3092f960b3c459cc71db1e0
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mr/mruby/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/mr/mruby/package.nix b/pkgs/by-name/mr/mruby/package.nix
index c0d78848697a..f5ac1c1fb3b4 100644
--- a/pkgs/by-name/mr/mruby/package.nix
+++ b/pkgs/by-name/mr/mruby/package.nix
@@ -4,6 +4,7 @@
   ruby,
   rake,
   fetchFromGitHub,
+  fetchpatch,
   testers,
 }:
 
@@ -18,6 +19,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-rCoEC1ioX6bOocPoPi+Lsn4PM8gY0DjKja1/MJvJ1n8=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2025-7207.patch";
+      url = "https://github.com/mruby/mruby/commit/1fdd96104180cc0fb5d3cb086b05ab6458911bb9.patch";
+      hash = "sha256-wtSlLydofkp2brk/pRiJqt4NhkGRdzsx7JpTmWu2B7I=";
+    })
+  ];
+
   nativeBuildInputs = [ rake ];
 
   nativeCheckInputs = [ ruby ];
