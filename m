From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "nixos/nixpkgs.config: make use of the module defined in config
Date: Sun, 09 Aug 2026 17:34:21 +0000
Message-ID: <523622.rc3744642250@nixpkgs.nixlore.dev>
In-Reply-To: <523622.rc3744501167@nixpkgs.nixlore.dev>
References: <523622@nixpkgs.nixlore.dev> <523622.rc3744501167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523622#discussion_r3744642250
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

This reproduces my final problem, that allowUnfreePredicate is not working on current master:

nix-build -A nixosTests.hedgedoc.containers.sqlite.system.build.toplevel

```
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f9a730ac833c..7e26e8669ff9 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -100,7 +100,11 @@
       system = null;
       modules = [
         ../modules/misc/nixpkgs/read-only.nix
-        { nixpkgs.pkgs = pkgs; }
+        { nixpkgs = {
+            config = import ./config.nix;
+            pkgs = pkgs;
+          };
+        }
         module
       ];
     };
diff --git a/nixos/tests/config.nix b/nixos/tests/config.nix
new file mode 100644
index 000000000000..7d28aeedf000
--- /dev/null
+++ b/nixos/tests/config.nix
@@ -0,0 +1,6 @@
+{lib, ...}:
+
+{ allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
+    "hedgedoc"
+  ];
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

```

My initial problem with merging is somehow caused by one config being defined in flake.nix and the other in a module and they are somehow imported as different paths...

```
nix-repl> :p nixosConfigurations.magnesium.options.nixpkgs.config.definitionsWithLocations
[
  {
    file = "/nix/store/rdcvka1jzmmryv61c2zi8zl6qzymgkbn-source/modules/base.nix";
    value = «lambda @ /nix/store/rdcvka1jzmmryv61c2zi8zl6qzymgkbn-source/config.nix:1:1»;
  }
  {
    file = "/nix/store/szs9cbxibfgnxvdnhhkqwlavk80a0qrn-source/flake.nix";
    value = «lambda @ /nix/store/rdcvka1jzmmryv61c2zi8zl6qzymgkbn-source/config.nix:1:1»;
  }
]
```

My config is not public, so it is hard for me to do a reproducer right now.
