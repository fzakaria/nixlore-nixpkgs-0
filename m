From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ci: module maintainer review requests; nixos/modules: init `meta.teams`
Date: Mon, 16 Feb 2026 15:43:32 +0000
Message-ID: <488014.c3909165903@nixpkgs.nixlore.dev>
In-Reply-To: <488014@nixpkgs.nixlore.dev>
References: <488014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488014#issuecomment-3909165903
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test at `modules/generic/meta-maintainers/test.nix` is broken by the `addCheck` introduction — the fake `ghost` maintainer isn't in `lib.maintainers` so it fails type checking:

```
$ nix-instantiate --eval modules/generic/meta-maintainers/test.nix
error: A definition for option `meta.maintainers' is not of type `list of lib.maintainers'.
```

One possible fix is to use `lib.extend` to inject `ghost` into `lib.maintainers`, and pass the extended lib via `specialArgs`:

```diff
diff --git a/modules/generic/meta-maintainers/test.nix b/modules/generic/meta-maintainers/test.nix
--- a/modules/generic/meta-maintainers/test.nix
+++ b/modules/generic/meta-maintainers/test.nix
@@ -14,9 +14,13 @@ let
   };
 in
 rec {
-  lib = import ../../../lib;
+  # Inject ghost into lib.maintainers so it passes the addCheck validation
+  lib = (import ../../../lib).extend (final: prev: {
+    maintainers = prev.maintainers // { inherit ghost; };
+  });
 
   example = lib.evalModules {
+    specialArgs = { inherit lib; };
     modules = [
       ../meta-maintainers.nix
       {
```
