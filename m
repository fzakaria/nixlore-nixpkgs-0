From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] muon: 0.4.0 -> 0.5.0, unbreak on darwin, enable tests
Date: Wed, 03 Sep 2025 11:10:21 +0000
Message-ID: <435249.rc2318631468@nixpkgs.nixlore.dev>
In-Reply-To: <435249.rc2314176499@nixpkgs.nixlore.dev>
References: <435249@nixpkgs.nixlore.dev> <435249.rc2314176499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435249#discussion_r2318631468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muon/package.nix b/pkgs/by-name/mu/muon/package.nix
> @@ -139,15 +116,39 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      name = "meson-tests";
> +      repo = "meson-tests";
> +      owner = "muon-build";
> +      rev = "db92588773a24f67cda2f331b945825ca3a63fa7";
> +      hash = "sha256-z4Fc1lr/m2MwIwhXJwoFWpzeNg+udzMxuw5Q/zVvpSM=";
> +    };
> +  };
> +  passthru.updateScript = callPackage ./update.nix { };

You can access srcs even when not in passthru.

```
nix-repl> muon.srcs
{
  meson-docs = « derivation /nix/store/wfg6yg8hifx0wz3wy8v95xapnym3dqsj-meson-docs.drv »;
  meson-tests = « derivation /nix/store/2hcxbhcrs6i94g586vlxpccpkp300ss0-meson-tests.drv »;
  muon-src = « derivation /nix/store/9kr8q8afs5izfarcjs8p1q06whxxdivh-muon-src.drv »;
}
```
```diff
diff --git a/pkgs/by-name/mu/muon/package.nix b/pkgs/by-name/mu/muon/package.nix
index fda410e91ff7..545097122ddd 100644
--- a/pkgs/by-name/mu/muon/package.nix
+++ b/pkgs/by-name/mu/muon/package.nix
@@ -20,7 +20,29 @@
   pname = "muon" + lib.optionalString embedSamurai "-embedded-samurai";
   version = "0.5.0";

-  srcs = builtins.attrValues finalAttrs.passthru.srcs;
+  srcs = {
+    muon-src = fetchFromSourcehut {
+      name = "muon-src";
+      owner = "~lattis";
+      repo = "muon";
+      tag = finalAttrs.version;
+      hash = "sha256-bWEYWUD+GK8R3yVnDTnzFWmm4KAuVPI+1yMfCXWcG/A=";
+    };
+    meson-docs = fetchFromGitHub {
+      name = "meson-docs";
+      repo = "meson-docs";
+      owner = "muon-build";
+      rev = "1017b3413601044fb41ad04977445e68a80e8181";
+      hash = "sha256-aFpyJFIqybLNKhm/kyfCjYylj7DE6muI1+OUh4Cq4WY=";
+    };
+    meson-tests = fetchFromGitHub {
+      name = "meson-tests";
+      repo = "meson-tests";
+      owner = "muon-build";
+      rev = "db92588773a24f67cda2f331b945825ca3a63fa7";
+      hash = "sha256-z4Fc1lr/m2MwIwhXJwoFWpzeNg+udzMxuw5Q/zVvpSM=";
+    };
+  };

   sourceRoot = "./muon-src";

@@ -123,29 +145,6 @@
     runHook postInstall
   '';

-  passthru.srcs = {
-    muon-src = fetchFromSourcehut {
-      name = "muon-src";
-      owner = "~lattis";
-      repo = "muon";
-      tag = finalAttrs.version;
-      hash = "sha256-bWEYWUD+GK8R3yVnDTnzFWmm4KAuVPI+1yMfCXWcG/A=";
-    };
-    meson-docs = fetchFromGitHub {
-      name = "meson-docs";
-      repo = "meson-docs";
-      owner = "muon-build";
-      rev = "1017b3413601044fb41ad04977445e68a80e8181";
-      hash = "sha256-aFpyJFIqybLNKhm/kyfCjYylj7DE6muI1+OUh4Cq4WY=";
-    };
-    meson-tests = fetchFromGitHub {
-      name = "meson-tests";
-      repo = "meson-tests";
-      owner = "muon-build";
-      rev = "db92588773a24f67cda2f331b945825ca3a63fa7";
-      hash = "sha256-z4Fc1lr/m2MwIwhXJwoFWpzeNg+udzMxuw5Q/zVvpSM=";
-    };
-  };
   passthru.updateScript = callPackage ./update.nix { };

   meta = {
```

We don't need to make things here more complicated than they need to be.
