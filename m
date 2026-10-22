From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spamassassin: enable structuredAttrs
Date: Thu, 22 Oct 2026 22:19:30 +0000
Message-ID: <577552.patch.ffb7624ed17a@nixpkgs.nixlore.dev>
In-Reply-To: <577552@nixpkgs.nixlore.dev>
References: <577552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577552/commits/ffb7624ed17a1d3e5c13a24af69716b23f242645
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
