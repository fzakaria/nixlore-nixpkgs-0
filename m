From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgrey: set pname and version
Date: Fri, 06 Feb 2026 16:25:09 +0000
Message-ID: <487676.patch.e1a902204063@nixpkgs.nixlore.dev>
In-Reply-To: <487676@nixpkgs.nixlore.dev>
References: <487676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487676/commits/e1a9022040635b7728a317598a312a9d162196f1
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postgrey/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/postgrey/package.nix b/pkgs/by-name/po/postgrey/package.nix
index 44b5e6ed32f4..df7e770ce002 100644
--- a/pkgs/by-name/po/postgrey/package.nix
+++ b/pkgs/by-name/po/postgrey/package.nix
@@ -25,13 +25,14 @@ let
       ParseSyslog
     ]
   );
+  pname = "postgrey";
   version = "1.37";
-  name = "postgrey-${version}";
 in
-runCommand name
+runCommand "${pname}-${version}"
   {
+    inherit pname version;
     src = fetchurl {
-      url = "https://postgrey.schweikert.ch/pub/${name}.tar.gz";
+      url = "https://postgrey.schweikert.ch/pub/${pname}-${version}.tar.gz";
       sha256 = "1xx51xih4711vrvc6d57il9ccallbljj5zhgqdb07jzmz11rakgz";
     };
     meta = {
