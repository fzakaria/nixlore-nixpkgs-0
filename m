From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "nixos/nixpkgs.config: make use of the module defined in config
Date: Sun, 09 Aug 2026 18:10:37 +0000
Message-ID: <523622.rc3744744392@nixpkgs.nixlore.dev>
In-Reply-To: <523622.rc3744501167@nixpkgs.nixlore.dev>
References: <523622@nixpkgs.nixlore.dev> <523622.rc3744501167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523622#discussion_r3744744392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -2,51 +2,12 @@
> [...]
> -
> -  optCall = f: x: if lib.isFunction f then f x else f;
> -
> -  mergeConfig =
> -    lhs_: rhs_:
> -    let
> -      lhs = optCall lhs_ { inherit lib pkgs; };
> -      rhs = optCall rhs_ { inherit lib pkgs; };

You might need to remove ``pkgs = pkgs`` and ``../modules/misc/nixpkgs/read-only.nix`` from the above example, but even than it is not doing what it is expected to do. I did more testing with this patch and everything did not behave like how I would expect it:

```patch
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f9a730ac833c..7bdd6c33d872 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -99,8 +99,20 @@
     import ../lib/eval-config.nix {
       system = null;
       modules = [
-        ../modules/misc/nixpkgs/read-only.nix
-        { nixpkgs.pkgs = pkgs; }
+        # ../modules/misc/nixpkgs/read-only.nix
+        { nixpkgs = {
+            # config = import ./config.nix;
+            config = {
+              allowUnfree = true;
+              allowUnfreePredicate = pkg: builtins.elem (pkgs.lib.getName pkg) [
+                "hedgedoc"
+              ];
+              allowNonSource = false;
+              allowNonSourcePredicate = x: false;
+            };
+            # pkgs = pkgs;
+          };
+        }
         module
       ];
     };
diff --git a/nixos/tests/config.nix b/nixos/tests/config.nix
new file mode 100644
index 000000000000..af8cb67fa0d1
--- /dev/null
+++ b/nixos/tests/config.nix
@@ -0,0 +1,8 @@
+{lib, ...}:
+
+{ allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
+    "hedgedoc"
+  ];
+  allowNonSource = false;
+  allowNonSourcePredicate = x: false;
+}
diff --git a/pkgs/by-name/he/hedgedoc/package.nix b/pkgs/by-name/he/hedgedoc/package.nix
index 89c8db8952ff..cc34e9fd1c6e 100644
--- a/pkgs/by-name/he/hedgedoc/package.nix
+++ b/pkgs/by-name/he/hedgedoc/package.nix
@@ -83,7 +83,7 @@
 
   meta = {
     description = "Realtime collaborative markdown notes on all platforms";
-    license = lib.licenses.agpl3Only;
+    license = lib.licenses.unfree;
     homepage = "https://hedgedoc.org";
     mainProgram = "hedgedoc";
     maintainers = with lib.maintainers; [ SuperSandro2000 ];
diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
index f9718b9d2f08..11cff6dbe7ff 100644
--- a/pkgs/by-name/se/searxng/package.nix
+++ b/pkgs/by-name/se/searxng/package.nix
@@ -104,6 +104,7 @@
         SuperSandro2000
         _999eagle
       ];
+      sourceProvenance = [ lib.sourceTypes.obfuscatedCode ];
     };
   }
 )
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index e814fff2ce8e..bf77a0e3f0e4 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -536,5 +536,6 @@
     teams = [ lib.teams.home-assistant ];
     platforms = lib.platforms.linux;
     mainProgram = "hass";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 }

```
