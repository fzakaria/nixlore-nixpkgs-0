From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: Disable strictflexarrays1 hardening
Date: Sun, 15 Mar 2026 06:23:41 +0000
Message-ID: <500004.patch.0c1079bdab7c@nixpkgs.nixlore.dev>
In-Reply-To: <500004@nixpkgs.nixlore.dev>
References: <500004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500004/commits/0c1079bdab7c31152f0d4ff877e9ecda5de59ddb
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chromium is not even -fstrict-flex-array=1 clean.
---
 pkgs/applications/networking/browsers/chromium/common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 7189c72f8218..d917fb15d124 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -758,6 +758,10 @@ let
         ${ungoogler}/utils/domain_substitution.py apply -r ${ungoogler}/domain_regex.list -f ${ungoogler}/domain_substitution.list -c ./ungoogled-domsubcache.tar.gz .
       '';
 
+    # Sadly, Chromium is not even -fstrict-flex-array=1 clean
+    # See https://github.com/NixOS/nixpkgs/issues/499982#issuecomment-4062355720
+    hardeningDisable = [ "strictflexarrays1" ];
+
     llvmCcAndBintools = symlinkJoin {
       name = "llvmCcAndBintools";
       paths = [
