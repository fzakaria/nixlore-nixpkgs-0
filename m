From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openconnect: fix missing `iconv` on Darwin
Date: Sun, 19 Apr 2026 22:57:49 +0000
Message-ID: <511586.patch.00bd3ffc1a00@nixpkgs.nixlore.dev>
In-Reply-To: <511586@nixpkgs.nixlore.dev>
References: <511586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511586/commits/00bd3ffc1a00d5e476f9a27c584ca50aac1783af
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openconnect/common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/networking/openconnect/common.nix b/pkgs/tools/networking/openconnect/common.nix
index be972bf2636b..b9ff4d68382e 100644
--- a/pkgs/tools/networking/openconnect/common.nix
+++ b/pkgs/tools/networking/openconnect/common.nix
@@ -38,6 +38,11 @@ stdenv.mkDerivation {
     "--without-openssl-version-check"
   ];
 
+  # Not finding iconv on Darwin
+  env = {
+    am_cv_func_iconv_works = "yes";
+  };
+
   buildInputs = [
     gmp
     libxml2
