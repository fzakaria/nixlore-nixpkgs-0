From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] top-level/by-name-overlay: don't set _internalCallByNamePackageFile attr
Date: Mon, 27 Jul 2026 23:39:20 +0000
Message-ID: <546052.rc3661678931@nixpkgs.nixlore.dev>
In-Reply-To: <546052.rc3661212901@nixpkgs.nixlore.dev>
References: <546052@nixpkgs.nixlore.dev> <546052.rc3661212901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546052#discussion_r3661678931
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
> @@ -46,13 +49,20 @@ let
> [...]
> +# We inline the function passed to `mapAttrs` below,
> +# instead of using a let expr, for performance reasons.
> +mapAttrs (
> +  _name: file:
> +  # nixpkgs-vet will error if the file doesn't exist. (NPV-143)
> +  # But due to to git's handling of empty directories, it's possible that empty
> +  # by-name directories exist locally. It's better to always do the
> +  # pathExists check: adding a config option for this is a 20% slowdown.

```patch
diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
index b496dc87ee8a..8cb58352ce0c 100644
--- a/pkgs/top-level/by-name-overlay.nix
+++ b/pkgs/top-level/by-name-overlay.nix
@@ -27,8 +27,12 @@ let
   # Type: String -> String -> AttrsOf Path
   namesForShard =
     shard: type:
-    if type != "directory" then
-      # Ignore all non-directories. Technically only README.md is allowed as a file in the base directory, so we could alternatively:
+    let
+      result = readDir (baseDirectory + "/${shard}");
+    in
+    if type != "directory" || result == { } then
+      # Ignore all non-directories and empty directories
+      # Technically only README.md is allowed as a file in the base directory, so we could alternatively:
       # - Assume that README.md is the only file and change the condition to `shard == "README.md"` for a minor performance improvement.
       #   This would however cause very poor error messages if there's other files.
       # - Ensure that README.md is the only file, throwing a better error message if that's not the case.
@@ -36,9 +40,7 @@ let
       # Additionally in either of those alternatives, we would have to duplicate the hardcoding of "README.md"
       { }
     else
-      mapAttrs (name: _: baseDirectory + "/${shard}/${name}/package.nix") (
-        readDir (baseDirectory + "/${shard}")
-      );
+      mapAttrs (name: _: baseDirectory + "/${shard}/${name}/package.nix") result;
```
