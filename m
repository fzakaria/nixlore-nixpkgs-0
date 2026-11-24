From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] pkgs/python/python-packages-base: inline variables and partially apply
Date: Tue, 24 Nov 2026 19:50:44 +0000
Message-ID: <592689.patch.9fd14279faa1@nixpkgs.nixlore.dev>
In-Reply-To: <592689@nixpkgs.nixlore.dev>
References: <592689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592689/commits/9fd14279faa1c65ab3eb4145786061f6cf6208bf
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/python-packages-base.nix            | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index e663ba316238..41ad60ecd68e 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -156,11 +156,15 @@ let
 
   # Get list of required Python modules given a list of derivations.
   requiredPythonModules =
+    let
+      defaultModules = [ python ];
+      getRequiredModules = catAttrs "requiredPythonModules";
+    in
     drvs:
     let
       modules = filter hasPythonModule drvs;
     in
-    unique ([ python ] ++ modules ++ concatLists (catAttrs "requiredPythonModules" modules));
+    unique (defaultModules ++ modules ++ concatLists (getRequiredModules modules));
 
   # Create a PYTHONPATH from a list of derivations. This function recurses into the items to find derivations
   # providing Python modules.
