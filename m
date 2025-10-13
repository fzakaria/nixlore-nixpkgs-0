From: "Dmitry Kalinkin" <dkalinkin1@bnl.gov>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] davix: fix for cmake 4
Date: Mon, 13 Oct 2025 20:39:20 +0000
Message-ID: <451783.patch.c2b01a8d5115@nixpkgs.nixlore.dev>
In-Reply-To: <451783@nixpkgs.nixlore.dev>
References: <451783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451783/commits/c2b01a8d511515b44b438222ea29906170f653b4
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/davix/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/da/davix/package.nix b/pkgs/by-name/da/davix/package.nix
index 5bdecbd6dff3..11f7408b6acd 100644
--- a/pkgs/by-name/da/davix/package.nix
+++ b/pkgs/by-name/da/davix/package.nix
@@ -61,6 +61,7 @@ stdenv.mkDerivation rec {
   '';
 
   cmakeFlags = [
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"
     "-DENABLE_TOOLS=${boolToUpper enableTools}"
     "-DEMBEDDED_LIBCURL=OFF"
     "-DLIBCURL_BACKEND_BY_DEFAULT=${boolToUpper defaultToLibcurl}"
