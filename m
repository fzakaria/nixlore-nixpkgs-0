From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging-next] chromium,electron: fix build with rust 1.89.0
Date: Tue, 19 Aug 2025 16:12:24 +0000
Message-ID: <434962.rc2285732124@nixpkgs.nixlore.dev>
In-Reply-To: <434962.r3132991831@nixpkgs.nixlore.dev>
References: <434962@nixpkgs.nixlore.dev> <434962.r3132991831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434962#discussion_r2285732124
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/patches/chromium-137-rust-FTBFS-suppress-warnings.patch b/pkgs/applications/networking/browsers/chromium/patches/chromium-137-rust-FTBFS-suppress-warnings.patch

```diff
diff --git a/pkgs/applications/networking/browsers/chromium/patches/chromium-134-rust-1.86-mismatched_lifetime_syntaxes.patch b/pkgs/applications/networking/browsers/chromium/patches/chromium-134-rust-1.86-mismatched_lifetime_syntaxes.patch
new file mode 100644
index 000000000000..51e60a711a7a
--- /dev/null
+++ b/pkgs/applications/networking/browsers/chromium/patches/chromium-134-rust-1.86-mismatched_lifetime_syntaxes.patch
@@ -0,0 +1,14 @@
+diff --git a/build/rust/cargo_crate.gni b/build/rust/cargo_crate.gni
+index 8266c44cbd1dfb8a53797dbe911ea74c32ce070e..ec7d751f2d068151dfeb71aa1f6510483bebd95c 100644
+--- a/build/rust/cargo_crate.gni
++++ b/build/rust/cargo_crate.gni
+@@ -285,6 +285,9 @@ template("cargo_crate") {
+     }
+     rustenv = _rustenv
+
++    # TODO(crbug.com/424424323): Clean up and enable.
++    rustflags += [ "-Amismatched_lifetime_syntaxes" ]
++
+     if (!defined(build_native_rust_unit_tests)) {
+       build_native_rust_unit_tests = _crate_type != "proc-macro"
+     }
diff --git a/pkgs/applications/networking/browsers/chromium/patches/chromium-137-rust-FTBFS-suppress-warnings.patch b/pkgs/applications/networking/browsers/chromium/patches/chromium-137-rust-FTBFS-suppress-warnings.patch
deleted file mode 100644
index d1985ec2ee35..000000000000
--- a/pkgs/applications/networking/browsers/chromium/patches/chromium-137-rust-FTBFS-suppress-warnings.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff -up src/build/rust/cargo_crate.gni.than src/build/rust/cargo_crate.gni
---- src/build/rust/cargo_crate.gni.than        2025-08-14 09:44:51.783560032 +0200
-+++ src/build/rust/cargo_crate.gni     2025-08-14 09:48:37.407051268 +0200
-@@ -276,6 +276,9 @@
-     }
-     rustenv = _rustenv
- 
-+    rustflags +=
-+        [ "--cap-lints=warn" ] # Suppress other warnings, causes FTBFS in Fedora build rhbz#2387446
-+
-     if (!defined(build_native_rust_unit_tests)) {
-       build_native_rust_unit_tests = _crate_type != "proc-macro"
-     }
```
