From: =?utf-8?q?Marvin_K=C3=B6nig?= <marvin.koenig@bkspartners.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcodes: 1.6.2 -> 2.1.0
Date: Tue, 29 Sep 2026 12:26:35 +0000
Message-ID: <568237.patch.b5bae86f91b1@nixpkgs.nixlore.dev>
In-Reply-To: <568237@nixpkgs.nixlore.dev>
References: <568237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568237/commits/b5bae86f91b103c8bd1532142aa5de54183a09e3
X-GitHub-Login: mkqavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/XcodesOrg/xcodes/compare/1.6.2...2.1.0

Changelog: https://github.com/XcodesOrg/xcodes/releases/tag/2.1.0
---
 pkgs/by-name/xc/xcodes/generated/default.nix  |  30 ++---
 .../xc/xcodes/generated/workspace-state.json  | 103 ++++++++++++------
 pkgs/by-name/xc/xcodes/package.nix            |   4 +-
 3 files changed, 87 insertions(+), 50 deletions(-)

diff --git a/pkgs/by-name/xc/xcodes/generated/default.nix b/pkgs/by-name/xc/xcodes/generated/default.nix
index 910f134c5bfe..86044a24d6ad 100644
--- a/pkgs/by-name/xc/xcodes/generated/default.nix
+++ b/pkgs/by-name/xc/xcodes/generated/default.nix
@@ -2,19 +2,21 @@
 {
   workspaceStateFile = ./workspace-state.json;
   hashes = {
-    "big-num" = "0wj45pmiafhbj5ch7b4s41ldycps0hcj29d0z6fanhiy7ljlhk35";
-    "data" = "1jf2y9dbg1qvxkkabdkihdnr1kmznq79h18j65a7iw1hljdp8hyg";
-    "Foundation" = "0hcpc15v38l32qc2sh4gqj909b1f90knln9yz3mfiyf6xi7iy6q7";
-    "KeychainAccess" = "0m57pq1vn5qarmlx5x4kfv0yzjylafl3ipih5p60zyfsx6k5b55l";
-    "LegibleError" = "137hc96cqpiwsyybj2xawyfmqh7rmk1khqkiqp3616ql909mh99y";
-    "Path.swift" = "05qk7kwb1254zwdxc3sjc3gprccnv9fwapmy5y6ygxjz8a6jfk83";
-    "PromiseKit" = "19pkhk505pz03hqmv8h1lgm83iw5jha6j1v06fyzz0xar2ywv6vg";
-    "Rainbow" = "0iv31azny668vpsjgmldgkgn9cp8i5h9rlc6w5bs8q63nwq19wb0";
-    "swift-argument-parser" = "19b4pkcx4xf0iwg0nbr7wvkkbwl6h8sch848gid6l98728glmcw9";
-    "swift-crypto" = "020b8q4ss2k7a65r5dgh59z40i6sn7ij1allxkh8c8a9d0jzn313";
-    "swift-srp" = "0nsinkgf050z1wkzmaxaf5qkvplsgyqwps9xi9zkbcg6y7143xy1";
-    "SwiftSoup" = "14klizw8jhmxhxays1b1yh4bp0nbb3l4l1pj6sdnf0iqs0wladv8";
-    "Version" = "0s5bwr1li6dnsnalfyraq1kzhqmmn9qwp1mld4msrn3q5vvjmql9";
-    "Yams" = "11abhcfkmqm3cmh7vp7rqzvxd1zj02j2866a2pp6v9m89456xb76";
+    "AsyncHTTPNetworkService" = "sha256-eL7dTv04dwqfn4lJoEmBf1mdsHJLDsSfYpQtpgWztqg=";
+    "big-num" = "sha256-bwzfIt856NW3L+EGhJ+M7WpuBdaC2tYH4spGPSYq7pE=";
+    "data" = "sha256-z0N0m6Qw8HhUMRIFmA62v86QbYNxtqXm7BuHt1rywsk=";
+    "KeychainAccess" = "sha256-tJRVpuna+Q/MLTDeOKhT1MvvwXaT9NJpzQoXuwO+p1Q=";
+    "LegibleError" = "sha256-PiVYE0gUm2DGxXFiOMOs+UBcneeqC7m81zxezExi8Iw=";
+    "LibFido2Swift" = "sha256-s5NrUK3hkx5JRd6AVLs6O8tM+GzCNa33VNLeyIzQXO0=";
+    "Path.swift" = "sha256-H4p4SRYXnuzjE8zwnMgU+T1EzkONREVt+laa3wE78yo=";
+    "Rainbow" = "sha256-YPEUMLfDYKRX4YbRnGCJ6LJk33yN1if13cgYb78KY0c=";
+    "swift-argument-parser" = "sha256-ibNKHxIHJWpafIggyDSChvI15+YnLwsej8B10tm8ZKU=";
+    "swift-crypto" = "sha256-Iwz7JWhJIYbg7JSqIOOx2kRAfirwtZKLUWcKrQlGCwg=";
+    "swift-srp" = "sha256-wfdBwvHmsTV/ij3py7F/mt49cXGqq/onDx8U4N60UVs=";
+    "SwiftSoup" = "sha256-aDdFOdA4AmebNvIGSuhYy4K7CPRhBe1Vh71CifiPdJI=";
+    "Version" = "sha256-ieIq9y542KwrabSGy3GytWL4Z8Aqe0eV1baZSEPmq2g=";
+    "XcodesKit" = "sha256-hhTv4G6B6fP7sx9QgnpcqUCHpOc2sJ4t2idDz8/L/c4=";
+    "XcodesLoginKit" = "sha256-X71MV5jF1tTWlKyfrxOYPNFhRpblm8vp0NFVzCrMz+Q=";
+    "Yams" = "sha256-AY/fIvB7THrl9GWzGJL8eDBbkcLw27tSRTGtUqmYw8k=";
   };
 }
diff --git a/pkgs/by-name/xc/xcodes/generated/workspace-state.json b/pkgs/by-name/xc/xcodes/generated/workspace-state.json
index 68cc38c3c716..9ea95880f760 100644
--- a/pkgs/by-name/xc/xcodes/generated/workspace-state.json
+++ b/pkgs/by-name/xc/xcodes/generated/workspace-state.json
@@ -5,52 +5,52 @@
       {
         "basedOn": null,
         "packageRef": {
-          "identity": "big-num",
+          "identity": "asynchttpnetworkservice",
           "kind": "remoteSourceControl",
-          "location": "https://github.com/adam-fowler/big-num",
-          "name": "big-num"
+          "location": "https://github.com/XcodesOrg/AsyncHTTPNetworkService",
+          "name": "AsyncHTTPNetworkService"
         },
         "state": {
           "checkoutState": {
-            "revision": "5c5511ad06aeb2b97d0868f7394e14a624bfb1c7",
-            "version": "2.0.2"
+            "branch": "main",
+            "revision": "12e225af8b5dc25afcfabfcf582a165b0581ab19"
           },
           "name": "sourceControlCheckout"
         },
-        "subpath": "big-num"
+        "subpath": "AsyncHTTPNetworkService"
       },
       {
         "basedOn": null,
         "packageRef": {
-          "identity": "data",
+          "identity": "big-num",
           "kind": "remoteSourceControl",
-          "location": "https://github.com/xcodereleases/data",
-          "name": "XcodeReleases"
+          "location": "https://github.com/adam-fowler/big-num",
+          "name": "big-num"
         },
         "state": {
           "checkoutState": {
-            "revision": "fcf527b187817f67c05223676341f3ab69d4214d"
+            "revision": "9059dcab8dd001b8143bc512b4477d079e97957f",
+            "version": "2.0.3"
           },
           "name": "sourceControlCheckout"
         },
-        "subpath": "data"
+        "subpath": "big-num"
       },
       {
         "basedOn": null,
         "packageRef": {
-          "identity": "foundation",
+          "identity": "data",
           "kind": "remoteSourceControl",
-          "location": "https://github.com/PromiseKit/Foundation.git",
-          "name": "PMKFoundation"
+          "location": "https://github.com/xcodereleases/data",
+          "name": "data"
         },
         "state": {
           "checkoutState": {
-            "revision": "985f17fa69ee0e5b7eb3ff9be87ffc4e05fc0927",
-            "version": "3.4.0"
+            "revision": "fcf527b187817f67c05223676341f3ab69d4214d"
           },
           "name": "sourceControlCheckout"
         },
-        "subpath": "Foundation"
+        "subpath": "data"
       },
       {
         "basedOn": null,
@@ -89,36 +89,36 @@
       {
         "basedOn": null,
         "packageRef": {
-          "identity": "path.swift",
+          "identity": "libfido2swift",
           "kind": "remoteSourceControl",
-          "location": "https://github.com/mxcl/Path.swift.git",
-          "name": "Path.swift"
+          "location": "https://github.com/kinoroy/LibFido2Swift",
+          "name": "LibFido2Swift"
         },
         "state": {
           "checkoutState": {
-            "revision": "dac007e907a4f4c565cfdc55a9ce148a761a11d5",
-            "version": "0.16.3"
+            "revision": "ac8596a852e2b008c5902a521cf4d9c7f0f05fba",
+            "version": "0.1.6"
           },
           "name": "sourceControlCheckout"
         },
-        "subpath": "Path.swift"
+        "subpath": "LibFido2Swift"
       },
       {
         "basedOn": null,
         "packageRef": {
-          "identity": "promisekit",
+          "identity": "path.swift",
           "kind": "remoteSourceControl",
-          "location": "https://github.com/mxcl/PromiseKit.git",
-          "name": "PromiseKit"
+          "location": "https://github.com/mxcl/Path.swift.git",
+          "name": "Path.swift"
         },
         "state": {
           "checkoutState": {
-            "revision": "8a98e31a47854d3180882c8068cc4d9381bf382d",
-            "version": "6.22.1"
+            "revision": "74ec90bbe50a3376e399286fed48b60db9b91bb1",
+            "version": "1.6.0"
           },
           "name": "sourceControlCheckout"
         },
-        "subpath": "PromiseKit"
+        "subpath": "Path.swift"
       },
       {
         "basedOn": null,
@@ -176,7 +176,7 @@
         "packageRef": {
           "identity": "swift-srp",
           "kind": "remoteSourceControl",
-          "location": "https://github.com/xcodesOrg/swift-srp",
+          "location": "https://github.com/xcodesorg/swift-srp",
           "name": "swift-srp"
         },
         "state": {
@@ -222,6 +222,40 @@
         },
         "subpath": "Version"
       },
+      {
+        "basedOn": null,
+        "packageRef": {
+          "identity": "xcodeskit",
+          "kind": "remoteSourceControl",
+          "location": "https://github.com/XcodesOrg/XcodesKit.git",
+          "name": "XcodesKit"
+        },
+        "state": {
+          "checkoutState": {
+            "revision": "4d3c6093980978b74c3fa42fc1b90cd1c34ac911",
+            "version": "1.1.0"
+          },
+          "name": "sourceControlCheckout"
+        },
+        "subpath": "XcodesKit"
+      },
+      {
+        "basedOn": null,
+        "packageRef": {
+          "identity": "xcodesloginkit",
+          "kind": "remoteSourceControl",
+          "location": "https://github.com/XcodesOrg/XcodesLoginKit.git",
+          "name": "XcodesLoginKit"
+        },
+        "state": {
+          "checkoutState": {
+            "branch": "main",
+            "revision": "929f9aac3140caf7b64cbb5385f4f645c5f9913d"
+          },
+          "name": "sourceControlCheckout"
+        },
+        "subpath": "XcodesLoginKit"
+      },
       {
         "basedOn": null,
         "packageRef": {
@@ -232,14 +266,15 @@
         },
         "state": {
           "checkoutState": {
-            "revision": "01835dc202670b5bb90d07f3eae41867e9ed29f6",
-            "version": "5.0.1"
+            "revision": "0d9ee7ea8c4ebd4a489ad7a73d5c6cad55d6fed3",
+            "version": "5.0.6"
           },
           "name": "sourceControlCheckout"
         },
         "subpath": "Yams"
       }
-    ]
+    ],
+    "prebuilts": []
   },
-  "version": 6
+  "version": 7
 }
diff --git a/pkgs/by-name/xc/xcodes/package.nix b/pkgs/by-name/xc/xcodes/package.nix
index 9c8f30b64131..5954ddcacc03 100644
--- a/pkgs/by-name/xc/xcodes/package.nix
+++ b/pkgs/by-name/xc/xcodes/package.nix
@@ -13,13 +13,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "xcodes";
-  version = "1.6.2";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "XcodesOrg";
     repo = "xcodes";
     rev = finalAttrs.version;
-    hash = "sha256-eH6AdboJsGQ0iWoRllOMzhjM/1t43DB1U0bOu6J/uo4=";
+    hash = "sha256-BUFcK+r7fDN7KC9PBikRGl355VouZ85ngcmVh7gj6tE=";
   };
 
   nativeBuildInputs = [
