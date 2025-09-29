From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/24] swiftPackages.*: update generated SwiftPM dependencies
Date: Mon, 29 Sep 2025 20:19:45 +0000
Message-ID: <447292.patch.c221712e4345@nixpkgs.nixlore.dev>
In-Reply-To: <447292@nixpkgs.nixlore.dev>
References: <447292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447292/commits/c221712e43455a079bc2558069de7834cbf9d8a6
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This includes adding new dependencies when appropriate
---
 .../swift/sourcekit-lsp/generated/default.nix | 24 +++---
 .../generated/workspace-state.json            | 80 +++++++++++++------
 .../swift/swift-docc/generated/default.nix    | 18 +++--
 .../swift-docc/generated/workspace-state.json | 60 +++++++++++---
 .../swift/swift-driver/generated/default.nix  | 10 +--
 .../generated/workspace-state.json            | 12 +--
 .../swift/swift-format/generated/default.nix  |  8 +-
 .../generated/workspace-state.json            | 40 +++++-----
 .../swift/swiftpm/generated/default.nix       | 18 +++--
 .../swiftpm/generated/workspace-state.json    | 62 ++++++++++----
 10 files changed, 220 insertions(+), 112 deletions(-)

diff --git a/pkgs/development/compilers/swift/sourcekit-lsp/generated/default.nix b/pkgs/development/compilers/swift/sourcekit-lsp/generated/default.nix
index d753f378946a..eb316fdf48c8 100644
--- a/pkgs/development/compilers/swift/sourcekit-lsp/generated/default.nix
+++ b/pkgs/development/compilers/swift/sourcekit-lsp/generated/default.nix
@@ -2,16 +2,18 @@
 {
   workspaceStateFile = ./workspace-state.json;
   hashes = {
-    "indexstore-db" = "0lf96m82s8f6lv67wbcnm9ii01fgw4bsr4vn2xp07ydfj1iqy8il";
-    "swift-argument-parser" = "1jph9w7lk9nr20fsv2c8p4hisx3dda817fh7pybd0r0j1jwa9nmw";
-    "swift-collections" = "1k6sjx5rqmp3gklny77b480hyzy6gkhpi23r0s8ljfbrcwawgnan";
-    "swift-crypto" = "0kllp7j0hd8k67l9b9zr2c3ddc5bvshldchzivhcz3q31qvq9ag8";
-    "swift-driver" = "0cbvddj54k3sbw0vzlmzhccs7h43hi5kq6i3n2i0mysz3bf0c6zg";
-    "swift-llbuild" = "106vnssh6pgy5s9dnq1hi1c9v2wkfydqgncg5dy7c9n23iisjy3s";
-    "swift-package-manager" = "1d1ngh7da42dm0rwkw7jzxa63a1rpc88wimm85w2j59cm446pk9k";
-    "swift-syntax" = "05394mzznmcrw246lyzsjsn1fmilj98jgkjyyxr2ynhnbgzp2jl2";
-    "swift-system" = "0402hkx2q2dv27gccnn8ma79ngvwiwzkhcv4zlcdldmy6cgi0px7";
-    "swift-tools-support-core" = "1qvblyiazv58qwyxgyk2dh5ymbab3y70vm2q81qs6rmv43hs8ciz";
-    "Yams" = "0b4lprxl4f6yqq0djnp394mxgmsxm2pljr7fh4f6ihdhnpwfsfvl";
+    "indexstore-db" = "sha256-2EIzEaVLHZ5vwO8skTaq9HoAaLuT9WFVLMgcgGYuVAk=";
+    "swift-argument-parser" = "sha256-qEJ329hqQyQVxtHScD7qPmWW9ZDf9bX+4xgpDlX0w5A=";
+    "swift-asn1" = "sha256-aN6BJOBvUCFn62mPv0nT4Z3edD1bQZ2zT5GubzdXZDw=";
+    "swift-certificates" = "sha256-34FcJfZgdufFehgjxgo8UbbFPnWnYsS6qR8SIba/WZg=";
+    "swift-collections" = "sha256-+f9Azcl+NbDvxlMsX0UbT3n87aYaBR1Kjp3rDqoLgkA=";
+    "swift-crypto" = "sha256-lcB497b/T1bHShPrjNjHthrs76pDFpU+4uN0uW4tz+4=";
+    "swift-driver" = "sha256-Xaz9gZuOspDb+PB67d6tXfpcs+kkDCPSkhu+eIfrb0A=";
+    "swift-llbuild" = "sha256-kUm8/+DWDBhuqU/kJBleqSl8/Vz478pMhx5QK2g7k0o=";
+    "swift-package-manager" = "sha256-7jkAum4nJj9ofVRF3RZDXAR6PyAjORPMnftTNnUrA+U=";
+    "swift-syntax" = "sha256-8XV2dlB3Vio5O+wFnS5EQeHyPCIgFyCjEYFGCWzOPwE=";
+    "swift-system" = "sha256-NpTzyppbOQR0Bg/0jrwdphZgbxyRrXy/4dnYcjFvY6w=";
+    "swift-tools-support-core" = "sha256-Pqy01AyDg7ZTyDM6lV69e6nhfhxwFTOhGFTfhcA1e9E=";
+    "Yams" = "sha256-AY/fIvB7THrl9GWzGJL8eDBbkcLw27tSRTGtUqmYw8k=";
   };
 }
diff --git a/pkgs/development/compilers/swift/sourcekit-lsp/generated/workspace-state.json b/pkgs/development/compilers/swift/sourcekit-lsp/generated/workspace-state.json
index b2659770cc7a..b0cf93cb193c 100644
--- a/pkgs/development/compilers/swift/sourcekit-lsp/generated/workspace-state.json
+++ b/pkgs/development/compilers/swift/sourcekit-lsp/generated/workspace-state.json
@@ -12,8 +12,8 @@
         },
         "state": {
           "checkoutState": {
-            "branch": "release/5.8",
-            "revision": "6caa12ab3bb6245eee4e09dce7677e64720c6545"
+            "branch": "release/5.10",
+            "revision": "89ec16c2ac1bb271614e734a2ee792224809eb20"
           },
           "name": "sourceControlCheckout"
         },
@@ -29,13 +29,47 @@
         },
         "state": {
           "checkoutState": {
-            "revision": "e394bf350e38cb100b6bc4172834770ede1b7232",
-            "version": "1.0.3"
+            "revision": "8f4d2753f0e4778c76d5f05ad16c74f707390531",
+            "version": "1.2.3"
           },
           "name": "sourceControlCheckout"
         },
         "subpath": "swift-argument-parser"
       },
+      {
+        "basedOn": null,
+        "packageRef": {
+          "identity": "swift-asn1",
+          "kind": "remoteSourceControl",
+          "location": "https://github.com/apple/swift-asn1.git",
+          "name": "swift-asn1"
+        },
+        "state": {
+          "checkoutState": {
+            "revision": "df5d2fcd22e3f480e3ef85bf23e277a4a0ef524d",
+            "version": "1.2.0"
+          },
+          "name": "sourceControlCheckout"
+        },
+        "subpath": "swift-asn1"
+      },
+      {
+        "basedOn": null,
+        "packageRef": {
+          "identity": "swift-certificates",
+          "kind": "remoteSourceControl",
+          "location": "https://github.com/apple/swift-certificates.git",
+          "name": "swift-certificates"
+        },
+        "state": {
+          "checkoutState": {
+            "revision": "83640c8097acaec17c9835a083e89678cb0f2b66",
+            "version": "1.3.0"
+          },
+          "name": "sourceControlCheckout"
+        },
+        "subpath": "swift-certificates"
+      },
       {
         "basedOn": null,
         "packageRef": {
@@ -46,8 +80,8 @@
         },
         "state": {
           "checkoutState": {
-            "revision": "937e904258d22af6e447a0b72c0bc67583ef64a2",
-            "version": "1.0.4"
+            "revision": "c11818f3cae0780656baa430b49e7f163f08dffd",
+            "version": "1.1.6"
           },
           "name": "sourceControlCheckout"
         },
@@ -63,8 +97,8 @@
         },
         "state": {
           "checkoutState": {
-            "revision": "75ec60b8b4cc0f085c3ac414f3dca5625fa3588e",
-            "version": "2.2.4"
+            "revision": "629f0b679d0fd0a6ae823d7f750b9ab032c00b80",
+            "version": "3.0.0"
           },
           "name": "sourceControlCheckout"
         },
@@ -80,8 +114,8 @@
         },
         "state": {
           "checkoutState": {
-            "branch": "release/5.8",
-            "revision": "7cfe0c0b6e6297efe88a3ce34e6138ee7eda969e"
+            "branch": "release/5.10",
+            "revision": "b461fd4fc51be8e1f2a3f4a2184b664b8846b46f"
           },
           "name": "sourceControlCheckout"
         },
@@ -97,8 +131,8 @@
         },
         "state": {
           "checkoutState": {
-            "branch": "release/5.8",
-            "revision": "dccfc2e127a34b89a849407594cf2d604b598ba9"
+            "branch": "release/5.10",
+            "revision": "fd7c2e0d9279edd023ced6b0a590f8407f5472f9"
           },
           "name": "sourceControlCheckout"
         },
@@ -114,8 +148,8 @@
         },
         "state": {
           "checkoutState": {
-            "branch": "release/5.8",
-            "revision": "6651d98a4ce3c6faa82768256ca286412bf4a04d"
+            "branch": "release/5.10",
+            "revision": "b5f8ad931b7a40b81f64765fa08c2751164759b4"
           },
           "name": "sourceControlCheckout"
         },
@@ -127,12 +161,12 @@
           "identity": "swift-syntax",
           "kind": "remoteSourceControl",
           "location": "https://github.com/apple/swift-syntax.git",
-          "name": "SwiftSyntax"
+          "name": "swift-syntax"
         },
         "state": {
           "checkoutState": {
-            "branch": "release/5.8",
-            "revision": "cd793adf5680e138bf2bcbaacc292490175d0dcd"
+            "branch": "release/5.10",
+            "revision": "cdd571f366a4298bb863a9dcfe1295bb595041d5"
           },
           "name": "sourceControlCheckout"
         },
@@ -148,8 +182,8 @@
         },
         "state": {
           "checkoutState": {
-            "revision": "836bc4557b74fe6d2660218d56e3ce96aff76574",
-            "version": "1.1.1"
+            "revision": "d2ba781702a1d8285419c15ee62fd734a9437ff5",
+            "version": "1.3.2"
           },
           "name": "sourceControlCheckout"
         },
@@ -165,8 +199,8 @@
         },
         "state": {
           "checkoutState": {
-            "branch": "release/5.8",
-            "revision": "ac4871e01ef338cb95b5d28328cab0ec1dfae935"
+            "branch": "release/5.10",
+            "revision": "90bdc2a157ebacc5d3de0c83e085d05d22ca5fa0"
           },
           "name": "sourceControlCheckout"
         },
@@ -182,8 +216,8 @@
         },
         "state": {
           "checkoutState": {
-            "revision": "f47ba4838c30dbd59998a4e4c87ab620ff959e8a",
-            "version": "5.0.5"
+            "revision": "0d9ee7ea8c4ebd4a489ad7a73d5c6cad55d6fed3",
+            "version": "5.0.6"
           },
           "name": "sourceControlCheckout"
         },
diff --git a/pkgs/development/compilers/swift/swift-docc/generated/default.nix b/pkgs/development/compilers/swift/swift-docc/generated/default.nix
index 47822ca40bb4..22bec28c102f 100644
--- a/pkgs/development/compilers/swift/swift-docc/generated/default.nix
+++ b/pkgs/development/compilers/swift/swift-docc/generated/default.nix
@@ -2,13 +2,15 @@
 {
   workspaceStateFile = ./workspace-state.json;
   hashes = {
-    "swift-argument-parser" = "1jph9w7lk9nr20fsv2c8p4hisx3dda817fh7pybd0r0j1jwa9nmw";
-    "swift-cmark" = "1qswlh6j9mlfq8qj7xfqspla7w7rrzvplgcs4mgllgi012yfgwnp";
-    "swift-crypto" = "020b8q4ss2k7a65r5dgh59z40i6sn7ij1allxkh8c8a9d0jzn313";
-    "swift-docc-plugin" = "11d6nhi139yzk1lxxrixsbgyj1bnvmh40wj30y725q83nqq49ljh";
-    "swift-docc-symbolkit" = "14w37wzbx1mygfwm4iv0ypj120n1axhk627rg5a7v8j0ln511r7s";
-    "swift-lmdb" = "0azmc24mnxn4pbda8w8v7hy3h0gqqm4br43pnr7lc4sfj3dcv43m";
-    "swift-markdown" = "1l4ydc0xyv88gnyc33p61qavdh8cv98c548n1icphrfd6i78yygw";
-    "swift-nio" = "04bvay94b34ynmlvgyl9a7f431l3cf8k2zr483spv8mvyh1hxiqn";
+    "swift-argument-parser" = "sha256-G4Tz/AdL5WbRq93aJnQhMjHLH7dEuhmXL3PPn+0H6vM=";
+    "swift-atomics" = "sha256-fjRGySMI7Mv52sCYejWI5YA+IcehOdz5XxK3p+hxwmU=";
+    "swift-cmark" = "sha256-1/LnvAggPkpfJZo9evfP+fCj6NXY9SMxwo7WJA2kXOM=";
+    "swift-collections" = "sha256-VtnHFWd5OUmRBnmIeOF8xn8PASLrHG/pfONWnEuX2sw=";
+    "swift-crypto" = "sha256-vBDjXtynl3HMq1RK/hMOu36b+0hX2SRRnwhPNjPUOsU=";
+    "swift-docc-plugin" = "sha256-r+cFtDTK6rRWDOOsgJNF6J2mfm/oKxoK7HIv6fpFW4o=";
+    "swift-docc-symbolkit" = "sha256-hAcoe57wE9gkPc1E/lXY41W+Eh3a7cUWfRv3Xi4rO2M=";
+    "swift-lmdb" = "sha256-dZDN2pBOE0ZPtneQvEjF+AE4PDwbcaTausR2W4lg9Ss=";
+    "swift-markdown" = "sha256-qb+mSS1A3WzLQdCB9lIz+UhSG9tf0hknitTfh6VIrHs=";
+    "swift-nio" = "sha256-KOvnE5VF6lw9hfTLHIlG+6EV/7kl8hL4IOIVoP2om3Q=";
   };
 }
diff --git a/pkgs/development/compilers/swift/swift-docc/generated/workspace-state.json b/pkgs/development/compilers/swift/swift-docc/generated/workspace-state.json
index 699de93f7907..76f5f228b274 100644
--- a/pkgs/development/compilers/swift/swift-docc/generated/workspace-state.json
+++ b/pkgs/development/compilers/swift/swift-docc/generated/workspace-state.json
@@ -12,13 +12,30 @@
         },
         "state": {
           "checkoutState": {
-            "revision": "e394bf350e38cb100b6bc4172834770ede1b7232",
-            "version": "1.0.3"
+            "revision": "fee6933f37fde9a5e12a1e4aeaa93fe60116ff2a",
+            "version": "1.2.2"
           },
           "name": "sourceControlCheckout"
         },
         "subpath": "swift-argument-parser"
       },
+      {
+        "basedOn": null,
+        "packageRef": {
+          "identity": "swift-atomics",
+          "kind": "remoteSourceControl",
+          "location": "https://github.com/apple/swift-atomics.git",
+          "name": "swift-atomics"
+        },
+        "state": {
+          "checkoutState": {
+            "revision": "6c89474e62719ddcc1e9614989fff2f68208fe10",
+            "version": "1.1.0"
+          },
+          "name": "sourceControlCheckout"
+        },
+        "subpath": "swift-atomics"
+      },
       {
         "basedOn": null,
         "packageRef": {
@@ -36,6 +53,23 @@
         },
         "subpath": "swift-cmark"
       },
+      {
+        "basedOn": null,
+        "packageRef": {
+          "identity": "swift-collections",
+          "kind": "remoteSourceControl",
+          "location": "https://github.com/apple/swift-collections.git",
+          "name": "swift-collections"
+        },
+        "state": {
+          "checkoutState": {
+            "revision": "937e904258d22af6e447a0b72c0bc67583ef64a2",
+            "version": "1.0.4"
+          },
+          "name": "sourceControlCheckout"
+        },
+        "subpath": "swift-collections"
+      },
       {
         "basedOn": null,
         "packageRef": {
@@ -46,8 +80,8 @@
         },
         "state": {
           "checkoutState": {
-            "revision": "ddb07e896a2a8af79512543b1c7eb9797f8898a5",
-            "version": "1.1.7"
+            "revision": "33a20e650c33f6d72d822d558333f2085effa3dc",
+            "version": "2.5.0"
           },
           "name": "sourceControlCheckout"
         },
@@ -63,8 +97,8 @@
         },
         "state": {
           "checkoutState": {
-            "revision": "3303b164430d9a7055ba484c8ead67a52f7b74f6",
-            "version": "1.0.0"
+            "revision": "9b1258905c21fc1b97bf03d1b4ca12c4ec4e5fda",
+            "version": "1.2.0"
           },
           "name": "sourceControlCheckout"
         },
@@ -80,8 +114,8 @@
         },
         "state": {
           "checkoutState": {
-            "branch": "main",
-            "revision": "b45d1f2ed151d057b54504d653e0da5552844e34"
+            "branch": "release/5.10",
+            "revision": "1d5aba8186fc648e17b30631b34043110ca8dd19"
           },
           "name": "sourceControlCheckout"
         },
@@ -97,7 +131,7 @@
         },
         "state": {
           "checkoutState": {
-            "branch": "main",
+            "branch": "release/5.10",
             "revision": "584941b1236b15bad74d8163785d389c028b1ad8"
           },
           "name": "sourceControlCheckout"
@@ -114,8 +148,8 @@
         },
         "state": {
           "checkoutState": {
-            "branch": "main",
-            "revision": "d491147940587dbadfb3472354f4d0c6e063e061"
+            "branch": "release/5.10",
+            "revision": "636291555b65bd59b2b3279abc7d03a622aa7c55"
           },
           "name": "sourceControlCheckout"
         },
@@ -131,8 +165,8 @@
         },
         "state": {
           "checkoutState": {
-            "revision": "1d425b0851ffa2695d488cce1d68df2539f42500",
-            "version": "2.31.2"
+            "revision": "2d8e6ca36fe3e8ed74b0883f593757a45463c34d",
+            "version": "2.53.0"
           },
           "name": "sourceControlCheckout"
         },
diff --git a/pkgs/development/compilers/swift/swift-driver/generated/default.nix b/pkgs/development/compilers/swift/swift-driver/generated/default.nix
index cb6f3cca078e..3651538c1a01 100644
--- a/pkgs/development/compilers/swift/swift-driver/generated/default.nix
+++ b/pkgs/development/compilers/swift/swift-driver/generated/default.nix
@@ -2,10 +2,10 @@
 {
   workspaceStateFile = ./workspace-state.json;
   hashes = {
-    "swift-argument-parser" = "1jph9w7lk9nr20fsv2c8p4hisx3dda817fh7pybd0r0j1jwa9nmw";
-    "swift-llbuild" = "106vnssh6pgy5s9dnq1hi1c9v2wkfydqgncg5dy7c9n23iisjy3s";
-    "swift-system" = "0402hkx2q2dv27gccnn8ma79ngvwiwzkhcv4zlcdldmy6cgi0px7";
-    "swift-tools-support-core" = "1qvblyiazv58qwyxgyk2dh5ymbab3y70vm2q81qs6rmv43hs8ciz";
-    "Yams" = "11abhcfkmqm3cmh7vp7rqzvxd1zj02j2866a2pp6v9m89456xb76";
+    "swift-argument-parser" = "sha256-G4Tz/AdL5WbRq93aJnQhMjHLH7dEuhmXL3PPn+0H6vM=";
+    "swift-llbuild" = "sha256-kUm8/+DWDBhuqU/kJBleqSl8/Vz478pMhx5QK2g7k0o=";
+    "swift-system" = "sha256-p18QHzO+NtoY/WQzOD+PfD+bjqrIWsbeEbsJLPqEAhA=";
+    "swift-tools-support-core" = "sha256-Pqy01AyDg7ZTyDM6lV69e6nhfhxwFTOhGFTfhcA1e9E=";
+    "Yams" = "sha256-5qxuCkmopm3uFcoYJKQA8ofW98f53H1gZaPiOh2DS4U=";
   };
 }
diff --git a/pkgs/development/compilers/swift/swift-driver/generated/workspace-state.json b/pkgs/development/compilers/swift/swift-driver/generated/workspace-state.json
index 09f0b7398d97..55bd4ea5fad1 100644
--- a/pkgs/development/compilers/swift/swift-driver/generated/workspace-state.json
+++ b/pkgs/development/compilers/swift/swift-driver/generated/workspace-state.json
@@ -12,8 +12,8 @@
         },
         "state": {
           "checkoutState": {
-            "revision": "e394bf350e38cb100b6bc4172834770ede1b7232",
-            "version": "1.0.3"
+            "revision": "fee6933f37fde9a5e12a1e4aeaa93fe60116ff2a",
+            "version": "1.2.2"
           },
           "name": "sourceControlCheckout"
         },
@@ -29,8 +29,8 @@
         },
         "state": {
           "checkoutState": {
-            "branch": "release/5.8",
-            "revision": "dccfc2e127a34b89a849407594cf2d604b598ba9"
+            "branch": "release/5.10",
+            "revision": "fd7c2e0d9279edd023ced6b0a590f8407f5472f9"
           },
           "name": "sourceControlCheckout"
         },
@@ -63,8 +63,8 @@
         },
         "state": {
           "checkoutState": {
-            "branch": "release/5.8",
-            "revision": "ac4871e01ef338cb95b5d28328cab0ec1dfae935"
+            "branch": "release/5.10",
+            "revision": "90bdc2a157ebacc5d3de0c83e085d05d22ca5fa0"
           },
           "name": "sourceControlCheckout"
         },
diff --git a/pkgs/development/compilers/swift/swift-format/generated/default.nix b/pkgs/development/compilers/swift/swift-format/generated/default.nix
index ec4969bc60b5..b01e3c6abf2d 100644
--- a/pkgs/development/compilers/swift/swift-format/generated/default.nix
+++ b/pkgs/development/compilers/swift/swift-format/generated/default.nix
@@ -2,9 +2,9 @@
 {
   workspaceStateFile = ./workspace-state.json;
   hashes = {
-    "swift-argument-parser" = "01p814snzlfpby2qj67a3dcnsa6038fbk8411npi28440w1hzpzx";
-    "swift-syntax" = "05394mzznmcrw246lyzsjsn1fmilj98jgkjyyxr2ynhnbgzp2jl2";
-    "swift-system" = "0402hkx2q2dv27gccnn8ma79ngvwiwzkhcv4zlcdldmy6cgi0px7";
-    "swift-tools-support-core" = "16kp0y1akr99v319j46x0zwc8kzh5klnqcvjhsb57ah5xr0l29bk";
+    "swift-argument-parser" = "sha256-JXNjFpLNaqzOGXlIgQtwzG2Yq1daOl4tmTAUcZL4thM=";
+    "swift-cmark" = "sha256-npLzvHtMmWZlqNIYOMAZfqyX2TOkICZNHCN1+laOBZA=";
+    "swift-markdown" = "sha256-F8xJYp8kf9IzLAe+HuKLFWJe3fdC2yewb+zaJgyeJ1U=";
+    "swift-syntax" = "sha256-8XV2dlB3Vio5O+wFnS5EQeHyPCIgFyCjEYFGCWzOPwE=";
   };
 }
diff --git a/pkgs/development/compilers/swift/swift-format/generated/workspace-state.json b/pkgs/development/compilers/swift/swift-format/generated/workspace-state.json
index b726eefc56ee..388535f3770f 100644
--- a/pkgs/development/compilers/swift/swift-format/generated/workspace-state.json
+++ b/pkgs/development/compilers/swift/swift-format/generated/workspace-state.json
@@ -12,8 +12,8 @@
         },
         "state": {
           "checkoutState": {
-            "branch": "main",
-            "revision": "c5050aa63ed5bb23209e7120b7ff6618ee06e0ee"
+            "revision": "309a47b2b1d9b5e991f36961c983ecec72275be3",
+            "version": "1.6.1"
           },
           "name": "sourceControlCheckout"
         },
@@ -22,53 +22,53 @@
       {
         "basedOn": null,
         "packageRef": {
-          "identity": "swift-syntax",
+          "identity": "swift-cmark",
           "kind": "remoteSourceControl",
-          "location": "https://github.com/apple/swift-syntax.git",
-          "name": "SwiftSyntax"
+          "location": "https://github.com/swiftlang/swift-cmark.git",
+          "name": "cmark-gfm"
         },
         "state": {
           "checkoutState": {
-            "branch": "main",
-            "revision": "cd793adf5680e138bf2bcbaacc292490175d0dcd"
+            "revision": "b97d09472e847a416629f026eceae0e2afcfad65",
+            "version": "0.7.0"
           },
           "name": "sourceControlCheckout"
         },
-        "subpath": "swift-syntax"
+        "subpath": "swift-cmark"
       },
       {
         "basedOn": null,
         "packageRef": {
-          "identity": "swift-system",
+          "identity": "swift-markdown",
           "kind": "remoteSourceControl",
-          "location": "https://github.com/apple/swift-system.git",
-          "name": "swift-system"
+          "location": "https://github.com/apple/swift-markdown.git",
+          "name": "swift-markdown"
         },
         "state": {
           "checkoutState": {
-            "revision": "836bc4557b74fe6d2660218d56e3ce96aff76574",
-            "version": "1.1.1"
+            "revision": "d8cf111c276ed18cff82d3cad563d2ca5903b982",
+            "version": "0.7.1"
           },
           "name": "sourceControlCheckout"
         },
-        "subpath": "swift-system"
+        "subpath": "swift-markdown"
       },
       {
         "basedOn": null,
         "packageRef": {
-          "identity": "swift-tools-support-core",
+          "identity": "swift-syntax",
           "kind": "remoteSourceControl",
-          "location": "https://github.com/apple/swift-tools-support-core.git",
-          "name": "swift-tools-support-core"
+          "location": "https://github.com/apple/swift-syntax.git",
+          "name": "swift-syntax"
         },
         "state": {
           "checkoutState": {
-            "branch": "main",
-            "revision": "1296d2f11b0226c4b83540010936c7238d21c12b"
+            "branch": "release/5.10",
+            "revision": "cdd571f366a4298bb863a9dcfe1295bb595041d5"
           },
           "name": "sourceControlCheckout"
         },
-        "subpath": "swift-tools-support-core"
+        "subpath": "swift-syntax"
       }
     ]
   },
diff --git a/pkgs/development/compilers/swift/swiftpm/generated/default.nix b/pkgs/development/compilers/swift/swiftpm/generated/default.nix
index dbcd0f18e71f..68e3f885d542 100644
--- a/pkgs/development/compilers/swift/swiftpm/generated/default.nix
+++ b/pkgs/development/compilers/swift/swiftpm/generated/default.nix
@@ -2,13 +2,15 @@
 {
   workspaceStateFile = ./workspace-state.json;
   hashes = {
-    "swift-argument-parser" = "1jph9w7lk9nr20fsv2c8p4hisx3dda817fh7pybd0r0j1jwa9nmw";
-    "swift-collections" = "1k6sjx5rqmp3gklny77b480hyzy6gkhpi23r0s8ljfbrcwawgnan";
-    "swift-crypto" = "0kllp7j0hd8k67l9b9zr2c3ddc5bvshldchzivhcz3q31qvq9ag8";
-    "swift-driver" = "0cbvddj54k3sbw0vzlmzhccs7h43hi5kq6i3n2i0mysz3bf0c6zg";
-    "swift-llbuild" = "106vnssh6pgy5s9dnq1hi1c9v2wkfydqgncg5dy7c9n23iisjy3s";
-    "swift-system" = "0402hkx2q2dv27gccnn8ma79ngvwiwzkhcv4zlcdldmy6cgi0px7";
-    "swift-tools-support-core" = "1qvblyiazv58qwyxgyk2dh5ymbab3y70vm2q81qs6rmv43hs8ciz";
-    "Yams" = "0b4lprxl4f6yqq0djnp394mxgmsxm2pljr7fh4f6ihdhnpwfsfvl";
+    "swift-argument-parser" = "sha256-qEJ329hqQyQVxtHScD7qPmWW9ZDf9bX+4xgpDlX0w5A=";
+    "swift-asn1" = "sha256-6NqPGUuM55YOXCMqNsqPm/3smKhSC2UIYHJSwtIiuoc=";
+    "swift-certificates" = "sha256-n5dE5J8f7PAVoJkIpiKrrDvB0xIil5VwtzC2mx6vz80=";
+    "swift-collections" = "sha256-WNj19mRvDSZNcDzZvmtS+jZxngBooiHekh3IsPZnKUQ=";
+    "swift-crypto" = "sha256-lcB497b/T1bHShPrjNjHthrs76pDFpU+4uN0uW4tz+4=";
+    "swift-driver" = "sha256-Xaz9gZuOspDb+PB67d6tXfpcs+kkDCPSkhu+eIfrb0A=";
+    "swift-llbuild" = "sha256-kUm8/+DWDBhuqU/kJBleqSl8/Vz478pMhx5QK2g7k0o=";
+    "swift-system" = "sha256-p18QHzO+NtoY/WQzOD+PfD+bjqrIWsbeEbsJLPqEAhA=";
+    "swift-tools-support-core" = "sha256-Pqy01AyDg7ZTyDM6lV69e6nhfhxwFTOhGFTfhcA1e9E=";
+    "Yams" = "sha256-AY/fIvB7THrl9GWzGJL8eDBbkcLw27tSRTGtUqmYw8k=";
   };
 }
diff --git a/pkgs/development/compilers/swift/swiftpm/generated/workspace-state.json b/pkgs/development/compilers/swift/swiftpm/generated/workspace-state.json
index 187df519fb7b..4b9689d8ab30 100644
--- a/pkgs/development/compilers/swift/swiftpm/generated/workspace-state.json
+++ b/pkgs/development/compilers/swift/swiftpm/generated/workspace-state.json
@@ -12,13 +12,47 @@
         },
         "state": {
           "checkoutState": {
-            "revision": "e394bf350e38cb100b6bc4172834770ede1b7232",
-            "version": "1.0.3"
+            "revision": "8f4d2753f0e4778c76d5f05ad16c74f707390531",
+            "version": "1.2.3"
           },
           "name": "sourceControlCheckout"
         },
         "subpath": "swift-argument-parser"
       },
+      {
+        "basedOn": null,
+        "packageRef": {
+          "identity": "swift-asn1",
+          "kind": "remoteSourceControl",
+          "location": "https://github.com/apple/swift-asn1.git",
+          "name": "swift-asn1"
+        },
+        "state": {
+          "checkoutState": {
+            "revision": "f70225981241859eb4aa1a18a75531d26637c8cc",
+            "version": "1.4.0"
+          },
+          "name": "sourceControlCheckout"
+        },
+        "subpath": "swift-asn1"
+      },
+      {
+        "basedOn": null,
+        "packageRef": {
+          "identity": "swift-certificates",
+          "kind": "remoteSourceControl",
+          "location": "https://github.com/apple/swift-certificates.git",
+          "name": "swift-certificates"
+        },
+        "state": {
+          "checkoutState": {
+            "revision": "01d7664523af5c169f26038f1e5d444ce47ae5ff",
+            "version": "1.0.1"
+          },
+          "name": "sourceControlCheckout"
+        },
+        "subpath": "swift-certificates"
+      },
       {
         "basedOn": null,
         "packageRef": {
@@ -29,8 +63,8 @@
         },
         "state": {
           "checkoutState": {
-            "revision": "937e904258d22af6e447a0b72c0bc67583ef64a2",
-            "version": "1.0.4"
+            "revision": "d029d9d39c87bed85b1c50adee7c41795261a192",
+            "version": "1.0.6"
           },
           "name": "sourceControlCheckout"
         },
@@ -46,8 +80,8 @@
         },
         "state": {
           "checkoutState": {
-            "revision": "75ec60b8b4cc0f085c3ac414f3dca5625fa3588e",
-            "version": "2.2.4"
+            "revision": "629f0b679d0fd0a6ae823d7f750b9ab032c00b80",
+            "version": "3.0.0"
           },
           "name": "sourceControlCheckout"
         },
@@ -63,8 +97,8 @@
         },
         "state": {
           "checkoutState": {
-            "branch": "release/5.8",
-            "revision": "7cfe0c0b6e6297efe88a3ce34e6138ee7eda969e"
+            "branch": "release/5.10",
+            "revision": "b461fd4fc51be8e1f2a3f4a2184b664b8846b46f"
           },
           "name": "sourceControlCheckout"
         },
@@ -80,8 +114,8 @@
         },
         "state": {
           "checkoutState": {
-            "branch": "release/5.8",
-            "revision": "dccfc2e127a34b89a849407594cf2d604b598ba9"
+            "branch": "release/5.10",
+            "revision": "fd7c2e0d9279edd023ced6b0a590f8407f5472f9"
           },
           "name": "sourceControlCheckout"
         },
@@ -114,8 +148,8 @@
         },
         "state": {
           "checkoutState": {
-            "branch": "release/5.8",
-            "revision": "ac4871e01ef338cb95b5d28328cab0ec1dfae935"
+            "branch": "release/5.10",
+            "revision": "90bdc2a157ebacc5d3de0c83e085d05d22ca5fa0"
           },
           "name": "sourceControlCheckout"
         },
@@ -131,8 +165,8 @@
         },
         "state": {
           "checkoutState": {
-            "revision": "f47ba4838c30dbd59998a4e4c87ab620ff959e8a",
-            "version": "5.0.5"
+            "revision": "0d9ee7ea8c4ebd4a489ad7a73d5c6cad55d6fed3",
+            "version": "5.0.6"
           },
           "name": "sourceControlCheckout"
         },
