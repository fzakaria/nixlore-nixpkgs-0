From: "b6d5b38e0d7ae6bd0d951815cd92df43" <b6d5b38e0d7ae6bd0d951815cd92df43@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flectar-mail: init at 0.1.0-alpha.7
Date: Sun, 15 Nov 2026 22:01:11 +0000
Message-ID: <583789.r5913145749@nixpkgs.nixlore.dev>
In-Reply-To: <583789@nixpkgs.nixlore.dev>
References: <583789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583789#pullrequestreview-5913145749
X-GitHub-Login: b6d5b38e0d7ae6bd0d951815cd92df43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempted to build this on `x86_64-linux` with `nixpkgs-review pr 583789` against current `master`, but the build fails during cargo compilation with:

```text
thread 'main' panicked at .../aws-lc-sys-0.44.0/builder/main.rs:767:9:
AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
```

On current `master`, `cargo-setup-hook` exports `AWS_LC_SYS_USE_SYSTEM="1"`. To resolve this, `aws-lc` needs to be added to the derivation's inputs and `buildInputs`:

```diff
diff --git a/pkgs/by-name/fl/flectar-mail/package.nix b/pkgs/by-name/fl/flectar-mail/package.nix
--- a/pkgs/by-name/fl/flectar-mail/package.nix
+++ b/pkgs/by-name/fl/flectar-mail/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  aws-lc,
   autoPatchelfHook,
   cacert,
   cmake,
@@ -53,6 +54,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];

   buildInputs = [
+    aws-lc
     dbus
     fontconfig
     sqlite
```

Testing this change locally confirms that adding `aws-lc` resolves the `aws-lc-sys` error and allows all dependencies to compile. Along with the suggestions from @debtquity above, this should get the package building cleanly against master.
