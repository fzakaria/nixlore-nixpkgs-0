From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.python3-otr: modernize
Date: Mon, 27 Jul 2026 00:38:50 +0000
Message-ID: <546133.patch.97daa666b632@nixpkgs.nixlore.dev>
In-Reply-To: <546133@nixpkgs.nixlore.dev>
References: <546133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546133/commits/97daa666b6321469ed710ac4aceb163d4838c7dd
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/python3-otr/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python3-otr/default.nix b/pkgs/development/python-modules/python3-otr/default.nix
index 1f1c56588816..576eb3631e47 100644
--- a/pkgs/development/python-modules/python3-otr/default.nix
+++ b/pkgs/development/python-modules/python3-otr/default.nix
@@ -8,15 +8,17 @@
   python3-application,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python3-otr";
   version = "2.1.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "AGProjects";
     repo = "python3-otr";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-jCyPEdWDEW1x0Id//yM67SvKvYpdyIfPmcCWiRgwvb0=";
   };
 
@@ -46,4 +48,4 @@ buildPythonPackage rec {
       lib.teams.ngi
     ];
   };
-}
+})
