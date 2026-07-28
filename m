From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: strip -mtls-dialect=gnu2 from clang wrapper
Date: Tue, 28 Jul 2026 22:06:37 +0000
Message-ID: <542332.rc3669512362@nixpkgs.nixlore.dev>
In-Reply-To: <542332.patch.0c841ee8dacc@nixpkgs.nixlore.dev>
References: <542332@nixpkgs.nixlore.dev> <542332.patch.0c841ee8dacc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542332#discussion_r3669512362
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
> @@ -120,6 +120,11 @@ let
>        + ''
>          substituteInPlace $out/nix-support/cc-cflags \
>            --replace-fail " -resource-dir=$out/resource-root" ""
> +        # Swift bundles Clang 16, which predates -mtls-dialect=gnu2

Unfortunately, this breaks Darwin and aarch64-linux because their wrappers don't have the dialect option. We should replicate the conditional used when defining `-mtls-dialect=gnu2`, here. This would also avoid unnecessary rebuilds on these platforms.

Something like (conceptually):

```diff
--- a/pkgs/development/compilers/swift/compiler/default.nix
+++ b/pkgs/development/compilers/swift/compiler/default.nix
@@ -120,6 +120,12 @@ let
       + ''
         substituteInPlace $out/nix-support/cc-cflags \
           --replace-fail " -resource-dir=$out/resource-root" ""
+      ''
+      + lib.optionalString (
+        targetPlatform.isLinux
+        && targetPlatform.isx86
+        && lib.versionAtLeast (lib.getVersion clang) "19.1"
+      ) ''
         # Swift bundles Clang 16, which predates -mtls-dialect=gnu2
         # support (added in Clang 19.1). The cc-wrapper adds it based
         # on the system Clang version, so strip it here.

```

Also below.

One measurement that this patch is properly scoped is the number of rebuilds for darwin is supposed to be 0 (as per labels assigned) - which will prove we don't unexpectedly modify build instructions there. (For aarch64-linux, labels don't have enough fidelity to distinguish between aarch64 and x86_64.)
