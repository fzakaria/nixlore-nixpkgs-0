From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigfetch: init at 0.23.0
Date: Mon, 06 Oct 2025 17:25:39 +0000
Message-ID: <448939.c3372966859@nixpkgs.nixlore.dev>
In-Reply-To: <448939@nixpkgs.nixlore.dev>
References: <448939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448939#issuecomment-3372966859
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@heisfer got it to work with these patches:


1) `darwin.patch` (actual file content)

```patch
diff --git a/build.zig b/build.zig
index 8093504..5ab12ca 100644
--- a/build.zig
+++ b/build.zig
@@ -27,6 +27,9 @@ pub fn build(b: *std.Build) void {
     if (target.result.os.tag == .macos) {
         exe.linkFramework("CoreFoundation");
         exe.linkFramework("IOKit");
+        exe.root_module.addFrameworkPath(.{
+            .cwd_relative = "@darwin-frameworks@",
+        });
     }
 
     if (target.result.os.tag == .linux) {
```


2) `package.nix` (patch)

```patch
diff --git a/pkgs/by-name/zi/zigfetch/package.nix b/pkgs/by-name/zi/zigfetch/package.nix
index 54c514dd7..e0b64c808 100644
--- a/pkgs/by-name/zi/zigfetch/package.nix
+++ b/pkgs/by-name/zi/zigfetch/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  replaceVars,
   zig,
   pciutils,
   apple-sdk,
@@ -19,6 +20,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-WDCaU/qCwSCSCVD2gY2EuTM4KBJb+foZ+7REazp+dpY=";
   };
 
+  patches = [
+    (replaceVars ./darwin.patch {
+      darwin-frameworks = "${apple-sdk.sdkroot}/System/Library/Frameworks";
+    })
+  ];
+
   nativeBuildInputs = [
     zig.hook
   ];

```

I think this is something the `zig.hook` should provide
