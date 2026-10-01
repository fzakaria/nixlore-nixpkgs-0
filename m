From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemc: default SC_CPLUSPLUS to C++17 in installed headers
Date: Thu, 01 Oct 2026 18:01:34 +0000
Message-ID: <569106.patch.1e48bc82157a@nixpkgs.nixlore.dev>
In-Reply-To: <569106@nixpkgs.nixlore.dev>
References: <569106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569106/commits/1e48bc82157a8fe24b0ba3a635056c07d5caad49
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/systemc/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sy/systemc/package.nix b/pkgs/by-name/sy/systemc/package.nix
index 6bb45b8d99bb..cb53e6833071 100644
--- a/pkgs/by-name/sy/systemc/package.nix
+++ b/pkgs/by-name/sy/systemc/package.nix
@@ -16,6 +16,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-v/PcQu0m/7zyx2TtpZrLFbHtknahgVCkzcRi3lgrRGw=";
   };
 
+  # consumers must see the SC_CPLUSPLUS the library was built with, otherwise it follows their own -std and fails to link
+  postPatch = ''
+    substituteInPlace src/sysc/kernel/sc_cmnhdr.h \
+      --replace-fail '#  define SC_CPLUSPLUS SC_CPLUSPLUS_AUTO_' '#  define SC_CPLUSPLUS 201703L'
+  '';
+
   nativeBuildInputs = [ cmake ];
 
   cmakeFlags = [
