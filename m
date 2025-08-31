From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.urwidgets: fix build
Date: Sun, 31 Aug 2025 12:10:17 +0000
Message-ID: <438872.patch.a2403e9b018f@nixpkgs.nixlore.dev>
In-Reply-To: <438872@nixpkgs.nixlore.dev>
References: <438872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438872/commits/a2403e9b018fc27cebc518dcd73acb910531d17e
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/urwidgets/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/urwidgets/default.nix b/pkgs/development/python-modules/urwidgets/default.nix
index 12dfa6b23d62..d8a9f39c855c 100644
--- a/pkgs/development/python-modules/urwidgets/default.nix
+++ b/pkgs/development/python-modules/urwidgets/default.nix
@@ -25,6 +25,8 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ urwid ];
 
+  pythonRelaxDeps = [ "urwid" ];
+
   pythonImportsCheck = [ "urwidgets" ];
 
   meta = with lib; {
