From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] omniroute: init at 3.8.53
Date: Sun, 02 Aug 2026 15:31:32 +0000
Message-ID: <548454.patch.ec04868a6dbd@nixpkgs.nixlore.dev>
In-Reply-To: <548454@nixpkgs.nixlore.dev>
References: <548454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548454/commits/ec04868a6dbd2f2bf68131d5fe8e1da9bf78055e
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode + claude-opus-5
---
 pkgs/by-name/om/omniroute/package.nix         |  89 ++++++++
 .../om/omniroute/swc-core-1.16.18.patch       | 202 ++++++++++++++++++
 2 files changed, 291 insertions(+)
 create mode 100644 pkgs/by-name/om/omniroute/package.nix
 create mode 100644 pkgs/by-name/om/omniroute/swc-core-1.16.18.patch

diff --git a/pkgs/by-name/om/omniroute/package.nix b/pkgs/by-name/om/omniroute/package.nix
new file mode 100644
index 000000000000..352d0eef9fa9
--- /dev/null
+++ b/pkgs/by-name/om/omniroute/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  pkg-config,
+  libsecret,
+  bun,
+  makeWrapper,
+  nodejs,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "omniroute";
+  version = "3.8.53";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "cheaper-inference";
+    repo = "OmniRoute";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+ImTZzi10hvj02qTWlO9J0XF6Y95JHUSFUHv/wdCddQ=";
+  };
+
+  patches = [
+    # @swc/core >= 1.16.13 ships its native addon as a compressed "carrier"
+    # that extracts itself into a cache directory on first load. Its security
+    # checks reject every cache root in the build sandbox, because / is owned
+    # by the unmapped overflow uid. 1.16.17 added an opt-out (see the env var
+    # below). Remove once upstream ships an @swc/core containing
+    # https://github.com/swc-project/swc/pull/12547.
+    ./swc-core-1.16.18.patch
+  ];
+
+  npmDepsFetcherVersion = 2;
+  npmDepsHash = "sha256-+0Fo13X8JzFLS+KZNl3Gs2yEFsq6jXTKSu2XxO3F93M=";
+
+  env = {
+    # Prevent onnxruntime-node to download GPU support files
+    ONNXRUNTIME_NODE_INSTALL = "skip";
+    # See the @swc/core patch above
+    SWC_NATIVE_BINDING_CACHE_SKIP_SECURITY_CHECK = "1";
+  };
+
+  # Prevent bun trying to download binaries
+  npmFlags = [ "--ignore-scripts" ];
+
+  postPatch = ''
+    # The build of opencode-plugin tries to use the internet
+    rm -r @omniroute/opencode-plugin
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    bun
+    makeWrapper
+  ];
+
+  buildInputs = [
+    libsecret
+  ];
+
+  npmBuildScript = "build:cli";
+
+  postInstall = ''
+    # Remove broken symlinks
+    find "$out" -xtype l -print -delete
+
+    # Provide required runtime binaries
+    wrapProgram $out/bin/omniroute \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          nodejs
+        ]
+      }
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "AI gateway supporting 300+ providers";
+    homepage = "https://omniroute.online/";
+    changelog = "https://github.com/diegosouzapw/OmniRoute/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mynacol ];
+    mainProgram = "omniroute";
+  };
+})
diff --git a/pkgs/by-name/om/omniroute/swc-core-1.16.18.patch b/pkgs/by-name/om/omniroute/swc-core-1.16.18.patch
new file mode 100644
index 000000000000..d43297571028
--- /dev/null
+++ b/pkgs/by-name/om/omniroute/swc-core-1.16.18.patch
@@ -0,0 +1,202 @@
+--- a/package-lock.json
++++ b/package-lock.json
+@@ -12726,9 +12726,9 @@
+       "license": "Apache-2.0"
+     },
+     "node_modules/@swc/core": {
+-      "version": "1.16.13",
+-      "resolved": "https://registry.npmjs.org/@swc/core/-/core-1.16.13.tgz",
+-      "integrity": "sha512-k4uUsIMS0IwOKVsrQs48IZK75O4roV3FnuJEdL7ES+DFESftdgvz73QBqN3VUAbUmUr78We4tzG0kgYj36M22Q==",
++      "version": "1.16.18",
++      "resolved": "https://registry.npmjs.org/@swc/core/-/core-1.16.18.tgz",
++      "integrity": "sha512-0cYQLkpcwUngg55TDwpwrrVOU+B6zh1NFbp+oS7dVFhmYkzaARelwugo/bzPJh1FrcnppmF+KTqioCGwyqbcEw==",
+       "hasInstallScript": true,
+       "license": "Apache-2.0",
+       "dependencies": {
+@@ -12743,18 +12743,18 @@
+         "url": "https://opencollective.com/swc"
+       },
+       "optionalDependencies": {
+-        "@swc/core-darwin-arm64": "1.16.13",
+-        "@swc/core-darwin-x64": "1.16.13",
+-        "@swc/core-linux-arm-gnueabihf": "1.16.13",
+-        "@swc/core-linux-arm64-gnu": "1.16.13",
+-        "@swc/core-linux-arm64-musl": "1.16.13",
+-        "@swc/core-linux-ppc64-gnu": "1.16.13",
+-        "@swc/core-linux-s390x-gnu": "1.16.13",
+-        "@swc/core-linux-x64-gnu": "1.16.13",
+-        "@swc/core-linux-x64-musl": "1.16.13",
+-        "@swc/core-win32-arm64-msvc": "1.16.13",
+-        "@swc/core-win32-ia32-msvc": "1.16.13",
+-        "@swc/core-win32-x64-msvc": "1.16.13"
++        "@swc/core-darwin-arm64": "1.16.18",
++        "@swc/core-darwin-x64": "1.16.18",
++        "@swc/core-linux-arm-gnueabihf": "1.16.18",
++        "@swc/core-linux-arm64-gnu": "1.16.18",
++        "@swc/core-linux-arm64-musl": "1.16.18",
++        "@swc/core-linux-ppc64-gnu": "1.16.18",
++        "@swc/core-linux-s390x-gnu": "1.16.18",
++        "@swc/core-linux-x64-gnu": "1.16.18",
++        "@swc/core-linux-x64-musl": "1.16.18",
++        "@swc/core-win32-arm64-msvc": "1.16.18",
++        "@swc/core-win32-ia32-msvc": "1.16.18",
++        "@swc/core-win32-x64-msvc": "1.16.18"
+       },
+       "peerDependencies": {
+         "@swc/helpers": ">=0.5.17"
+@@ -12766,9 +12766,9 @@
+       }
+     },
+     "node_modules/@swc/core-darwin-arm64": {
+-      "version": "1.16.13",
+-      "resolved": "https://registry.npmjs.org/@swc/core-darwin-arm64/-/core-darwin-arm64-1.16.13.tgz",
+-      "integrity": "sha512-JrMH2h7ohd4mOIneNRx/diqTmCDSdWfp9uOdQ8VJ2V2CA7jOJ1jWb+qp8RoZLqgiVmwDDC7eySKB1kbvZ+jVXQ==",
++      "version": "1.16.18",
++      "resolved": "https://registry.npmjs.org/@swc/core-darwin-arm64/-/core-darwin-arm64-1.16.18.tgz",
++      "integrity": "sha512-ozgiCHyFDCwfXzTnaLR+i8WxEyt06GTudn9rPh08vj+u3Z8vMvt5Pi8T+BikyNXm7y++h6UMdqsnJuWrV+tk2A==",
+       "cpu": [
+         "arm64"
+       ],
+@@ -12782,9 +12782,9 @@
+       }
+     },
+     "node_modules/@swc/core-darwin-x64": {
+-      "version": "1.16.13",
+-      "resolved": "https://registry.npmjs.org/@swc/core-darwin-x64/-/core-darwin-x64-1.16.13.tgz",
+-      "integrity": "sha512-HauZMRxpOImRxgY6GXjw5gbD8ts2NcPZuLMM8htY8Mic7j1Izt/lxkXrKYUwqyU56YLwQZ4dHRT+6jFHkztcag==",
++      "version": "1.16.18",
++      "resolved": "https://registry.npmjs.org/@swc/core-darwin-x64/-/core-darwin-x64-1.16.18.tgz",
++      "integrity": "sha512-tuwxXi+sjxxTAi7GP3NeQXQxOf4SXSiFxKAMYLBdoy7JqGYby6uSDXojcFoLOhSp7oiNGstnaFXxfbP0Hpro9w==",
+       "cpu": [
+         "x64"
+       ],
+@@ -12798,9 +12798,9 @@
+       }
+     },
+     "node_modules/@swc/core-linux-arm-gnueabihf": {
+-      "version": "1.16.13",
+-      "resolved": "https://registry.npmjs.org/@swc/core-linux-arm-gnueabihf/-/core-linux-arm-gnueabihf-1.16.13.tgz",
+-      "integrity": "sha512-tUSojGIythnHJKrElDM9OvuhBnK+FF39eM9iIBgj9kdfbAm6PhAM7dKbaSDcnX2gOLG2slkasjD0Z8m/YUlzOA==",
++      "version": "1.16.18",
++      "resolved": "https://registry.npmjs.org/@swc/core-linux-arm-gnueabihf/-/core-linux-arm-gnueabihf-1.16.18.tgz",
++      "integrity": "sha512-SMdhmY1P9Kveh0MRj6vqQF98bsjnDa0lBBvkd/lcpxmjj5QHJOQAU0N3g6h7GPWpBMs3h2g3lHu/QTDn+uMsXg==",
+       "cpu": [
+         "arm"
+       ],
+@@ -12814,9 +12814,9 @@
+       }
+     },
+     "node_modules/@swc/core-linux-arm64-gnu": {
+-      "version": "1.16.13",
+-      "resolved": "https://registry.npmjs.org/@swc/core-linux-arm64-gnu/-/core-linux-arm64-gnu-1.16.13.tgz",
+-      "integrity": "sha512-qS3bk/ezRrLXGn1b764S/EG3/oKj6uRhnTNRAALpnuu8d9I0YwSiUkQghnX7lOH9X/yRr+qrFI3R0wAruO47Tg==",
++      "version": "1.16.18",
++      "resolved": "https://registry.npmjs.org/@swc/core-linux-arm64-gnu/-/core-linux-arm64-gnu-1.16.18.tgz",
++      "integrity": "sha512-ep/mQyhblQYZ6tkfq0IJspcVSFl5jdywks3kejanrbB31uuujRD/QWOoGNp2L3lLRdAdQvgl/M3pA7g3hSuQug==",
+       "cpu": [
+         "arm64"
+       ],
+@@ -12833,9 +12833,9 @@
+       }
+     },
+     "node_modules/@swc/core-linux-arm64-musl": {
+-      "version": "1.16.13",
+-      "resolved": "https://registry.npmjs.org/@swc/core-linux-arm64-musl/-/core-linux-arm64-musl-1.16.13.tgz",
+-      "integrity": "sha512-aeoYoG6fQsOS3mFOuTKvnJo1aaaxYNI0aRRlhdHaGP4q1YQx4XOc5Hkd35IFduWCBG3eZl3fPTjRuYvxpl7eTA==",
++      "version": "1.16.18",
++      "resolved": "https://registry.npmjs.org/@swc/core-linux-arm64-musl/-/core-linux-arm64-musl-1.16.18.tgz",
++      "integrity": "sha512-pkzGVxrAQu5+febW1a/Aiph3YJk0UiJKXoWbxnDVEIOZWkk5aETHTuyVsOQ3kOgn2dzNMvJVeqcoEQdH+ntqWQ==",
+       "cpu": [
+         "arm64"
+       ],
+@@ -12852,9 +12852,9 @@
+       }
+     },
+     "node_modules/@swc/core-linux-ppc64-gnu": {
+-      "version": "1.16.13",
+-      "resolved": "https://registry.npmjs.org/@swc/core-linux-ppc64-gnu/-/core-linux-ppc64-gnu-1.16.13.tgz",
+-      "integrity": "sha512-eEFoueZXWZ2S1lsqL8Ve2C8RjhzH9+Ktj8U4IGTUQL6CNG04+VhQiYQWJOf5xfVBU6I+PbH80yvsYegqZOOSZQ==",
++      "version": "1.16.18",
++      "resolved": "https://registry.npmjs.org/@swc/core-linux-ppc64-gnu/-/core-linux-ppc64-gnu-1.16.18.tgz",
++      "integrity": "sha512-v9kiu4as1pJyQ8ESFTtMNydZ99m86QXLfAtm+XiKPKS93pXL80BCaXokAs9ebioGkIXgmwfbzUCdUC62H3JWkw==",
+       "cpu": [
+         "ppc64"
+       ],
+@@ -12871,9 +12871,9 @@
+       }
+     },
+     "node_modules/@swc/core-linux-s390x-gnu": {
+-      "version": "1.16.13",
+-      "resolved": "https://registry.npmjs.org/@swc/core-linux-s390x-gnu/-/core-linux-s390x-gnu-1.16.13.tgz",
+-      "integrity": "sha512-K0q1ReVXL3d5bzBgZxS+yJq5q2xRjg4k2XXGj9yiCEpE5ZqJGQ4Gtk1sRrk8W2lo3KY0DCJD3Myt6x2SMvGArQ==",
++      "version": "1.16.18",
++      "resolved": "https://registry.npmjs.org/@swc/core-linux-s390x-gnu/-/core-linux-s390x-gnu-1.16.18.tgz",
++      "integrity": "sha512-vU7TKRJ26i86YQr4QY/5bdcH72KzkBbSSUfPlErW6d6KOR47BcVGlYZFTcMMYlmd3CVSXFHW18tBSila66YfoA==",
+       "cpu": [
+         "s390x"
+       ],
+@@ -12890,9 +12890,9 @@
+       }
+     },
+     "node_modules/@swc/core-linux-x64-gnu": {
+-      "version": "1.16.13",
+-      "resolved": "https://registry.npmjs.org/@swc/core-linux-x64-gnu/-/core-linux-x64-gnu-1.16.13.tgz",
+-      "integrity": "sha512-Qvpihw30irhIjy2f91BR1pamcJBCgf8hmr9XWenztAX1YLkneRkkTB/PFGWQubhaBqQhY2uZKViMj/xV61uMBQ==",
++      "version": "1.16.18",
++      "resolved": "https://registry.npmjs.org/@swc/core-linux-x64-gnu/-/core-linux-x64-gnu-1.16.18.tgz",
++      "integrity": "sha512-Ml6kbe0BoVJkSgmYPAEUudGcu84jaQeqDN8xeMumbwNpT0vlmm7241Ddp9XKCjQABvjomnXF0OiNOAfjBhNDNw==",
+       "cpu": [
+         "x64"
+       ],
+@@ -12909,9 +12909,9 @@
+       }
+     },
+     "node_modules/@swc/core-linux-x64-musl": {
+-      "version": "1.16.13",
+-      "resolved": "https://registry.npmjs.org/@swc/core-linux-x64-musl/-/core-linux-x64-musl-1.16.13.tgz",
+-      "integrity": "sha512-iCGxHbh3Cq5vqRvCPlw3XkkDz4RlkPSyQwfFKbOKTMj5tiEuojY/rLmf4BMfI9Z8yPJTf9VB07t3NbKInoC97g==",
++      "version": "1.16.18",
++      "resolved": "https://registry.npmjs.org/@swc/core-linux-x64-musl/-/core-linux-x64-musl-1.16.18.tgz",
++      "integrity": "sha512-TGU24+QmmS8y/hg0BLKgOU3W5TCcQC9bgGl8AB0R61gTNQdWdcmCehRLAJwlZfxtAml66xMJ6PWrX8NKrABOsA==",
+       "cpu": [
+         "x64"
+       ],
+@@ -12928,9 +12928,9 @@
+       }
+     },
+     "node_modules/@swc/core-win32-arm64-msvc": {
+-      "version": "1.16.13",
+-      "resolved": "https://registry.npmjs.org/@swc/core-win32-arm64-msvc/-/core-win32-arm64-msvc-1.16.13.tgz",
+-      "integrity": "sha512-iOabn6cd+hg3cnoKlAC8j3Yufv8nQHBVU5OIDX8dCPA95PjAZ0B0TlDn9sWivk8ezo/cLJux7p9n0B9vRej+1Q==",
++      "version": "1.16.18",
++      "resolved": "https://registry.npmjs.org/@swc/core-win32-arm64-msvc/-/core-win32-arm64-msvc-1.16.18.tgz",
++      "integrity": "sha512-S53hm7Amc3YV8t2BUT6R7J+zSnwiGarG+GnxMca4W0uMkxBZ3Gl6jBwEgb6YqrYjf2DzOuRfauztqptCO76a/w==",
+       "cpu": [
+         "arm64"
+       ],
+@@ -12944,9 +12944,9 @@
+       }
+     },
+     "node_modules/@swc/core-win32-ia32-msvc": {
+-      "version": "1.16.13",
+-      "resolved": "https://registry.npmjs.org/@swc/core-win32-ia32-msvc/-/core-win32-ia32-msvc-1.16.13.tgz",
+-      "integrity": "sha512-+1b/3xBNuVbpnJIZUCAaSdscOPYRWq85eohKx44y/3qbPp56UMiCJWBiWtyr7K5F1nf1JENXm2IBSEJaLgWq6Q==",
++      "version": "1.16.18",
++      "resolved": "https://registry.npmjs.org/@swc/core-win32-ia32-msvc/-/core-win32-ia32-msvc-1.16.18.tgz",
++      "integrity": "sha512-+6/10+OJmU12zWkrPVG0QeQEr8VsWeF8gyXrOfHZMIfMOfz8/ULXVZPhV9GhGMKSWake1xEJj2IYCiFRS/xMpQ==",
+       "cpu": [
+         "ia32"
+       ],
+@@ -12960,9 +12960,9 @@
+       }
+     },
+     "node_modules/@swc/core-win32-x64-msvc": {
+-      "version": "1.16.13",
+-      "resolved": "https://registry.npmjs.org/@swc/core-win32-x64-msvc/-/core-win32-x64-msvc-1.16.13.tgz",
+-      "integrity": "sha512-6kEJhYshk7OVoVIWryiHqjCNuwZeOlPTS6et+bKV/WhtHs8fLA01wyTLrQGi+4ultgRe/o0M4b25K/KKdvl0dQ==",
++      "version": "1.16.18",
++      "resolved": "https://registry.npmjs.org/@swc/core-win32-x64-msvc/-/core-win32-x64-msvc-1.16.18.tgz",
++      "integrity": "sha512-7LsVrIICAZWSajXT6DwO7PYSTnW9maamOCyQylaOh13Viptrgi/7hl9fP75SiHe+kscaJahGXcorgt4MOOh/1w==",
+       "cpu": [
+         "x64"
+       ],
