From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] gnuradio.pkgs.mkDerivation: Allow finalAttrs pattern
Date: Thu, 14 Aug 2025 20:46:06 +0000
Message-ID: <433777.patch.89911efe11e3@nixpkgs.nixlore.dev>
In-Reply-To: <433777@nixpkgs.nixlore.dev>
References: <433777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433777/commits/89911efe11e34b9e412b45bf095bdc1aafa4e800
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/gnuradio-modules/mkDerivation.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/gnuradio-modules/mkDerivation.nix b/pkgs/development/gnuradio-modules/mkDerivation.nix
index 960ecd413439..b18e24b6a2bc 100644
--- a/pkgs/development/gnuradio-modules/mkDerivation.nix
+++ b/pkgs/development/gnuradio-modules/mkDerivation.nix
@@ -7,6 +7,9 @@ mkDerivation:
 
 args:
 
+let
+# Common validation and processing logic
+processArgs = args:
 # Check if it's supposed to not get built for the current gnuradio version
 if (builtins.hasAttr "disabled" args) && args.disabled then
   let
@@ -35,4 +38,12 @@ else
       ];
     };
   in
-  mkDerivation (args // args_)
+  args // args_;
+
+in
+if builtins.isFunction args then
+  # Function form: args is (finalAttrs -> attrset)
+  mkDerivation (finalAttrs: processArgs (args finalAttrs))
+else
+  # Attrset form: args is attrset
+  mkDerivation (processArgs args)
