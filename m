From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqmi: enable strictDeps
Date: Mon, 27 Apr 2026 01:37:00 +0000
Message-ID: <509396.c4323643047@nixpkgs.nixlore.dev>
In-Reply-To: <509396@nixpkgs.nixlore.dev>
References: <509396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509396#issuecomment-4323643047
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This works but having these inputs duplicated between buildInputs and nativeBuildInputs feels weird? I'm always a bit confused by GNOME related stuff. Pointers would be appreciated.

it's OK to put `pkg-config` in both `nativeBuildInputs` and `depsBuildBuild` -- build systems will consult either `${PKG_CONFIG}` and `${PKG_CONFIG_FOR_BUILD}` to invoke the appropriate one.

adding `pkg-config` to `depsBuildBuild` _while keeping the existing one that's in `nativeBuildInputs`_ seems to be what we want. none of the other deps need to be moved around/duplicated.

```diff
diff --git a/pkgs/by-name/li/libqmi/package.nix b/pkgs/by-name/li/libqmi/package.nix
--- a/pkgs/by-name/li/libqmi/package.nix
+++ b/pkgs/by-name/li/libqmi/package.nix
@@ -14,6 +14,7 @@
   python3,
   mesonEmulatorHook,
   libgudev,
+  bash,
   bash-completion,
   libmbim,
   libqrtr-glib,
@@ -41,6 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-bJbNfnKVJuhy/6EJgu5b7t6vxNTex/5heTzMzTzVREw=";
   };

+  depsBuildBuild = [
+    pkg-config
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
@@ -61,6 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];

   buildInputs = [
+    bash  # otherwise $out/bin/qmi-network has impure #!/bin/sh shebang.
     bash-completion
     libmbim
   ]
@@ -85,6 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];

   doCheck = true;
+  strictDeps = true;

   postPatch = ''
     patchShebangs \
```
