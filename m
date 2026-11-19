From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] berd: init at 0.6.5
Date: Thu, 19 Nov 2026 14:42:49 +0000
Message-ID: <580616.c7012402750@nixpkgs.nixlore.dev>
In-Reply-To: <580616@nixpkgs.nixlore.dev>
References: <580616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580616#issuecomment-7012402750
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, Berd won’t be as easy to fix as block-catch. It’s using Rust. We have an example in-tree with Handy ([here](https://github.com/NixOS/nixpkgs/blob/7641fed12601e32e85c963cf33e97c8ea70e13b3/pkgs/by-name/ha/handy/package.nix#L81-L87) and [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ha/handy/add-plugin-path-for-swift-macros.patch)), but Berd is using swift-rs, so it can’t use the same patch. 😕

This patch works for me. It’s hacky, but the right fix would be to add support for macro plugins to swift-rs, which is way beyond the scope of a package PR. The patch also depends on the changes to Catch I mentioned in https://github.com/NixOS/nixpkgs/pull/580909.

```patch
diff --git a/pkgs/by-name/be/berd/add-plugin-path-for-swift-macros.patch b/pkgs/by-name/be/berd/add-plugin-path-for-swift-macros.patch
new file mode 100644
index 0000000000..64d0ce417f
--- /dev/null
+++ b/pkgs/by-name/be/berd/add-plugin-path-for-swift-macros.patch
@@ -0,0 +1,13 @@
+diff -ur a/berd-@berd-version@-vendor/source-registry-0/swift-rs-@swift-rs-version@/src-rs/build.rs b/berd-@berd-version@-vendor/source-registry-0/swift-rs-@swift-rs-version@/src-rs/build.rs
+--- a/berd-@berd-version@-vendor/source-registry-0/swift-rs-@swift-rs-version@/src-rs/build.rs	2026-11-19 09:21:14.735208832 -0500
++++ b/berd-@berd-version@-vendor/source-registry-0/swift-rs-@swift-rs-version@/src-rs/build.rs	2026-11-19 09:20:58.252592671 -0500
+@@ -270,6 +270,9 @@
+                 // Necessary for iOS compilation.
+                 .args(["-Xswiftc", "-sdk"])
+                 .args(["-Xswiftc", sdk_path.trim()])
++                .args(["-Xswiftc", "-external-plugin-path"])
++                .args(["-Xswiftc", "@open-apple-macros@/lib/swift/host/plugins#@open-apple-macros@/libexec/swift/plugins/OpenAppleMacrosServer"])
++                .args(["--disable-sandbox"]) // Because Nixpkgs builds already happen in a sandbox.
+                 // Override target triple for each swiftc instance.
+                 // Necessary for iOS compilation.
+                 .args(["-Xswiftc", "-target"])
diff --git a/pkgs/by-name/be/berd/package.nix b/pkgs/by-name/be/berd/package.nix
index 973feb9fc8..1852de7830 100644
--- a/pkgs/by-name/be/berd/package.nix
+++ b/pkgs/by-name/be/berd/package.nix
@@ -29,9 +29,11 @@
   block-catch,
   cacert,
   coreutils,
+  open-apple-macros,
   swift,
   swiftpm,
   xcbuild,
+  replaceVars,
   writableTmpDirAsHomeHook,
   nix-update-script,
 }:
@@ -104,6 +106,20 @@
     hash = "sha256-dGpMXPE9qV4rrpdO2VsHeMSoaUKUQCAKeoIhliTC81s=";
   };
 
+  patchFlags = [
+    "-p1"
+    "-d"
+    ".."
+  ];
+
+  patches = lib.optionals stdenv.hostPlatform.isDarwin [
+    (replaceVars ./add-plugin-path-for-swift-macros.patch {
+      inherit open-apple-macros;
+      berd-version = finalAttrs.version;
+      swift-rs-version = "1.0.7";
+    })
+  ];
+
   cargoRoot = "src-tauri";
   buildAndTestSubdir = "src-tauri";
   cargoHash = "sha256-aSy2R3Gr1ZIImrHjaqlvIs4Pm+cV1A8RzxPJqxnG8Ks=";
```
