From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/41] spamassassin: enable structuredAttrs
Date: Mon, 26 Oct 2026 11:58:49 +0000
Message-ID: <579193.patch.c6cd4fd47b97@nixpkgs.nixlore.dev>
In-Reply-To: <579193@nixpkgs.nixlore.dev>
References: <579193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579193/commits/c6cd4fd47b973737f3bae85bc43bcbddbb67411b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spamassassin/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spamassassin/package.nix b/pkgs/by-name/sp/spamassassin/package.nix
index e6391911552a..fc41a3aeeab0 100644
--- a/pkgs/by-name/sp/spamassassin/package.nix
+++ b/pkgs/by-name/sp/spamassassin/package.nix
@@ -74,7 +74,10 @@ perlPackages.buildPerlPackage rec {
     "ENABLE_SSL=yes"
   ];
 
-  makeMakerFlags = [ "SYSCONFDIR=/etc LOCALSTATEDIR=/var/lib/spamassassin" ];
+  makeMakerFlags = [
+    "SYSCONFDIR=/etc"
+    "LOCALSTATEDIR=/var/lib/spamassassin"
+  ];
 
   __darwinAllowLocalNetworking = true;
 
@@ -139,6 +142,8 @@ perlPackages.buildPerlPackage rec {
     done
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://spamassassin.apache.org/";
     description = "Open-Source Spam Filter";
