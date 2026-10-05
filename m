From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] python3Packages.copier: fix makeWrapperArgs
Date: Mon, 05 Oct 2026 01:52:25 +0000
Message-ID: <570347.patch.cb10b147905c@nixpkgs.nixlore.dev>
In-Reply-To: <570347@nixpkgs.nixlore.dev>
References: <570347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570347/commits/cb10b147905c5ce45866e509b6c2ab8999204212
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/copier/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/copier/default.nix b/pkgs/development/python-modules/copier/default.nix
index dfa79a8b236e..7cba64ce7c2c 100644
--- a/pkgs/development/python-modules/copier/default.nix
+++ b/pkgs/development/python-modules/copier/default.nix
@@ -70,7 +70,12 @@ buildPythonPackage (finalAttrs: {
     questionary
   ];
 
-  makeWrapperArgs = [ "--suffix PATH : ${lib.makeBinPath [ git ]}" ];
+  makeWrapperArgs = [
+    "--suffix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ git ])
+  ];
 
   passthru.updateScript = nix-update-script { };
 
