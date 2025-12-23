From: "Mrmaxmeier" <Mrmaxmeier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gitbutler: 0.15.10 -> 0.18.3
Date: Tue, 23 Dec 2025 23:37:05 +0000
Message-ID: <473706.patch.a555995c6a92@nixpkgs.nixlore.dev>
In-Reply-To: <473706@nixpkgs.nixlore.dev>
References: <473706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473706/commits/a555995c6a92ac26fdb3cf76addad8d5f9a2a292
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gi/gitbutler/gix-from-crates-io.patch     | 5253 +++++++----------
 pkgs/by-name/gi/gitbutler/package.nix         |   74 +-
 2 files changed, 2157 insertions(+), 3170 deletions(-)

diff --git a/pkgs/by-name/gi/gitbutler/gix-from-crates-io.patch b/pkgs/by-name/gi/gitbutler/gix-from-crates-io.patch
index b686317c2c7a..28118fdc3eef 100644
--- a/pkgs/by-name/gi/gitbutler/gix-from-crates-io.patch
+++ b/pkgs/by-name/gi/gitbutler/gix-from-crates-io.patch
@@ -1,1415 +1,1020 @@
 diff --git a/Cargo.lock b/Cargo.lock
-index 60b520f8d..8406c39d0 100644
+index 6ee5075ea..291e43241 100644
 --- a/Cargo.lock
 +++ b/Cargo.lock
-@@ -13,9 +13,9 @@ dependencies = [
+@@ -157,9 +157,9 @@ dependencies = [
  
  [[package]]
- name = "adler2"
--version = "2.0.0"
-+version = "2.0.1"
+ name = "anstyle-svg"
+-version = "0.1.11"
++version = "0.1.12"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "512761e0bb2578dd7380c6baaa0f4ce03e84f95e960231d1dec8bf4d7d6e2627"
-+checksum = "320119579fcad9c21884f5c4861d16174d0e06250625266f50fe6898340abefa"
- 
- [[package]]
- name = "aes"
-@@ -95,9 +95,9 @@ checksum = "84521a3cf562bc62942e294181d9eef17eb38ceb8c68677bc49f144e4c3d4f8d"
- 
- [[package]]
- name = "android_logger"
--version = "0.15.0"
-+version = "0.15.1"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "f6f39be698127218cca460cb624878c9aa4e2b47dba3b277963d2bf00bad263b"
-+checksum = "dbb4e440d04be07da1f1bf44fb4495ebd58669372fe0cffa6e48595ac5bd88a3"
- dependencies = [
-  "android_log-sys",
-  "env_filter",
-@@ -115,9 +115,9 @@ dependencies = [
- 
- [[package]]
- name = "anstream"
--version = "0.6.18"
-+version = "0.6.20"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "8acc5369981196006228e28809f761875c0327210a891e941f4c683b3a99529b"
-+checksum = "3ae563653d1938f79b1ab1b5e668c87c76a9930414574a6583a7b7e11a8e6192"
- dependencies = [
-  "anstyle",
-  "anstyle-parse",
-@@ -130,37 +130,37 @@ dependencies = [
- 
- [[package]]
- name = "anstyle"
--version = "1.0.10"
-+version = "1.0.11"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "55cc3b69f167a1ef2e161439aa98aed94e6028e5f9a59be9a6ffb47aef1651f9"
-+checksum = "862ed96ca487e809f1c8e5a8447f6ee2cf102f846893800b20cebdf541fc6bbd"
- 
- [[package]]
- name = "anstyle-parse"
--version = "0.2.6"
-+version = "0.2.7"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "3b2d16507662817a6a20a9ea92df6652ee4f94f914589377d69f3b21bc5798a9"
-+checksum = "4e7644824f0aa2c7b9384579234ef10eb7efb6a0deb83f9630a49594dd9c15c2"
- dependencies = [
-  "utf8parse",
- ]
- 
- [[package]]
- name = "anstyle-query"
--version = "1.1.2"
-+version = "1.1.4"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "79947af37f4177cfead1110013d678905c37501914fba0efea834c3fe9a8d60c"
-+checksum = "9e231f6134f61b71076a3eab506c379d4f36122f2af15a9ff04415ea4c3339e2"
- dependencies = [
-- "windows-sys 0.59.0",
-+ "windows-sys 0.60.2",
- ]
- 
- [[package]]
- name = "anstyle-wincon"
--version = "3.0.7"
-+version = "3.0.10"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "ca3534e77181a9cc07539ad51f2141fe32f6c3ffd4df76db8ad92346b003ae4e"
-+checksum = "3e0633414522a32ffaac8ac6cc8f748e090c5717661fddeea04219e2344f5f2a"
+-checksum = "26b9ec8c976eada1b0f9747a3d7cc4eae3bef10613e443746e7487f26c872fde"
++checksum = "e22d9f3dea8bbda97c75bd0f0203e23f1e190d6d6f27a40e10063946dc4d4362"
  dependencies = [
   "anstyle",
-- "once_cell",
-- "windows-sys 0.59.0",
-+ "once_cell_polyfill",
-+ "windows-sys 0.60.2",
- ]
- 
- [[package]]
-@@ -180,15 +180,15 @@ dependencies = [
- 
- [[package]]
- name = "arboard"
--version = "3.5.0"
-+version = "3.6.0"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "c1df21f715862ede32a0c525ce2ca4d52626bb0007f8c18b87a384503ac33e70"
-+checksum = "55f533f8e0af236ffe5eb979b99381df3258853f00ba2e44b6e1955292c75227"
- dependencies = [
+  "anstyle-lossy",
+@@ -203,11 +203,11 @@ dependencies = [
   "clipboard-win",
   "image",
   "log",
-  "objc2 0.6.1",
-- "objc2-app-kit 0.3.1",
-+ "objc2-app-kit",
+- "objc2 0.6.3",
++ "objc2",
+  "objc2-app-kit",
   "objc2-core-foundation",
   "objc2-core-graphics",
-  "objc2-foundation 0.3.1",
-@@ -213,14 +213,14 @@ checksum = "7c02d123df017efcdfbd739ef81735b36c5ba83ec3c59c80a9d7ecc718f92e50"
- 
- [[package]]
- name = "ashpd"
--version = "0.9.2"
-+version = "0.11.0"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "4d43c03d9e36dd40cab48435be0b09646da362c278223ca535493877b2c1dee9"
-+checksum = "6cbdf310d77fd3aaee6ea2093db7011dc2d35d2eb3481e5607f1f8d942ed99df"
- dependencies = [
-  "enumflags2",
-  "futures-channel",
-  "futures-util",
-- "rand 0.8.5",
-+ "rand 0.9.2",
-  "raw-window-handle",
-  "serde",
-  "serde_repr",
-@@ -229,7 +229,7 @@ dependencies = [
-  "wayland-backend",
-  "wayland-client",
-  "wayland-protocols",
-- "zbus 4.4.0",
-+ "zbus 5.9.0",
- ]
- 
- [[package]]
-@@ -262,9 +262,9 @@ dependencies = [
- 
- [[package]]
- name = "async-channel"
--version = "2.3.1"
-+version = "2.5.0"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "89b47800b0be77592da0afd425cc03468052844aff33b84e33cc696f64e77b6a"
-+checksum = "924ed96dd52d1b75e9c1a3e6275715fd320f5f9439fb5a4a11fa51f4221158d2"
- dependencies = [
-  "concurrent-queue",
-  "event-listener-strategy",
-@@ -288,9 +288,9 @@ dependencies = [
- 
- [[package]]
- name = "async-io"
--version = "2.4.0"
-+version = "2.5.0"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "43a2b323ccce0a1d90b449fd71f2a06ca7faa7c54c2751f06c9bd851fc061059"
-+checksum = "19634d6336019ef220f09fd31168ce5c184b295cbf80345437cc36094ef223ca"
- dependencies = [
-  "async-lock",
-  "cfg-if",
-@@ -299,17 +299,16 @@ dependencies = [
+- "objc2-foundation 0.3.2",
++ "objc2-foundation",
+  "parking_lot",
+  "percent-encoding",
+  "windows-sys 0.60.2",
+@@ -299,16 +299,16 @@ dependencies = [
   "futures-lite",
   "parking",
   "polling",
-- "rustix 0.38.44",
-+ "rustix 1.0.8",
+- "rustix 1.1.2",
++ "rustix",
   "slab",
-- "tracing",
-- "windows-sys 0.59.0",
-+ "windows-sys 0.60.2",
+  "windows-sys 0.61.2",
  ]
  
  [[package]]
  name = "async-lock"
--version = "3.4.0"
-+version = "3.4.1"
+-version = "3.4.1"
++version = "3.4.2"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "ff6e472cdea888a4bd64f342f09b3f50e1886d32afe8df3d663c01140b811b18"
-+checksum = "5fd03604047cee9b6ce9de9f70c6cd540a0520c813cbd49bae61f33ab80ed1dc"
+-checksum = "5fd03604047cee9b6ce9de9f70c6cd540a0520c813cbd49bae61f33ab80ed1dc"
++checksum = "290f7f2596bd5b78a9fec8088ccd89180d7f9f55b94b0576823bbbdc72ee8311"
  dependencies = [
   "event-listener",
   "event-listener-strategy",
-@@ -350,14 +349,14 @@ checksum = "0289cba6d5143bfe8251d57b4a8cac036adf158525a76533a7082ba65ec76398"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
+@@ -329,7 +329,7 @@ dependencies = [
+  "eventsource-stream",
+  "futures",
+  "rand 0.9.2",
+- "reqwest 0.12.24",
++ "reqwest 0.12.27",
+  "reqwest-eventsource",
+  "secrecy",
+  "serde",
+@@ -345,9 +345,9 @@ dependencies = [
  
  [[package]]
- name = "async-process"
--version = "2.3.0"
-+version = "2.4.0"
+ name = "async-openai-macros"
+-version = "0.1.0"
++version = "0.1.1"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "63255f1dc2381611000436537bbedfe83183faa303a5a0edaf191edef06526bb"
-+checksum = "65daa13722ad51e6ab1a1b9c01299142bc75135b337923cfa10e79bbbd669f00"
+-checksum = "0289cba6d5143bfe8251d57b4a8cac036adf158525a76533a7082ba65ec76398"
++checksum = "81872a8e595e8ceceab71c6ba1f9078e313b452a1e31934e6763ef5d308705e4"
  dependencies = [
-  "async-channel",
-  "async-io",
-@@ -368,8 +367,7 @@ dependencies = [
+  "proc-macro2",
+  "quote",
+@@ -369,7 +369,7 @@ dependencies = [
   "cfg-if",
   "event-listener",
   "futures-lite",
-- "rustix 0.38.44",
-- "tracing",
-+ "rustix 1.0.8",
- ]
- 
- [[package]]
-@@ -380,14 +378,14 @@ checksum = "3b43422f69d8ff38f95f1b2bb76517c91589a924d1559a0e935d7c8ce0274c11"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
+- "rustix 1.1.2",
++ "rustix",
  ]
  
  [[package]]
- name = "async-signal"
--version = "0.2.10"
-+version = "0.2.12"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "637e00349800c0bdf8bfc21ebbc0b6524abea702b0da4168ac00d070d0c0b9f3"
-+checksum = "f567af260ef69e1d52c2b560ce0ea230763e6fbb9214a85d768760a920e3e3c1"
- dependencies = [
-  "async-io",
-  "async-lock",
-@@ -395,10 +393,10 @@ dependencies = [
+@@ -395,7 +395,7 @@ dependencies = [
   "cfg-if",
   "futures-core",
   "futures-io",
-- "rustix 0.38.44",
-+ "rustix 1.0.8",
+- "rustix 1.1.2",
++ "rustix",
   "signal-hook-registry",
   "slab",
-- "windows-sys 0.59.0",
-+ "windows-sys 0.60.2",
- ]
- 
- [[package]]
-@@ -420,7 +418,7 @@ checksum = "c7c24de15d275a1ecfd47a380fb4d5ec9bfe0933f309ed5e705b775596a3574d"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
+  "windows-sys 0.61.2",
+@@ -455,9 +455,9 @@ checksum = "c08606f8c3cbf4ce6ec8e28fb0014a2c086708fe954eaa885384a6165172e7e8"
  
  [[package]]
-@@ -437,7 +435,7 @@ checksum = "e539d3fca749fcee5236ab05e93a52867dd549cc157c8cb7f99595f3cedffdb5"
+ name = "axum"
+-version = "0.8.7"
++version = "0.8.8"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "5b098575ebe77cb6d14fc7f32749631a6e44edbef6b796f89b020e99ba20d425"
++checksum = "8b52af3cb4058c895d37317bb27508dccc8e5f2d39454016b297bf4a400597b8"
  dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
+  "axum-core",
+  "base64 0.22.1",
+@@ -600,22 +600,13 @@ dependencies = [
+  "generic-array",
  ]
  
+-[[package]]
+-name = "block2"
+-version = "0.5.1"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "2c132eebf10f5cad5289222520a4a058514204aed6d791f1cf4fe8088b82d15f"
+-dependencies = [
+- "objc2 0.5.2",
+-]
+-
  [[package]]
-@@ -471,9 +469,9 @@ checksum = "1505bd5d3d116872e7271a6d4e16d81d0c8570876c8de68093a09ac269d8aac0"
- 
- [[package]]
- name = "autocfg"
--version = "1.4.0"
-+version = "1.5.0"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "ace50bade8e6234aa140d9a2f552bbee1db4d353f69b8217bc503490fc1a9f26"
-+checksum = "c08606f8c3cbf4ce6ec8e28fb0014a2c086708fe954eaa885384a6165172e7e8"
- 
- [[package]]
- name = "axum"
-@@ -691,9 +689,9 @@ dependencies = [
- 
- [[package]]
- name = "blocking"
--version = "1.6.1"
-+version = "1.6.2"
+ name = "block2"
+ version = "0.6.2"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "703f41c54fc768e63e091340b424302bb1c29ef4aa0c7f10fe849dfb114d29ea"
-+checksum = "e83f8d02be6967315521be875afa792a316e28d57b5a2d401897e2a7921b7f21"
+ checksum = "cdeb9d870516001442e364c5220d3574d2da8dc765554b4a617230d33fa58ef5"
  dependencies = [
-  "async-channel",
-  "async-task",
-@@ -722,7 +720,7 @@ dependencies = [
-  "proc-macro-crate 3.3.0",
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
+- "objc2 0.6.3",
++ "objc2",
  ]
  
  [[package]]
-@@ -759,9 +757,9 @@ dependencies = [
+@@ -697,9 +688,9 @@ dependencies = [
  
  [[package]]
  name = "bumpalo"
--version = "3.17.0"
-+version = "3.19.0"
+-version = "3.19.0"
++version = "3.19.1"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "1628fb46dfa0b37568d12e5edd512553eccf6a22a78e8bde00bb4aed84d5bdbf"
-+checksum = "46c5e41b57b8bba42a04676d81cb89e9ee8e859a1a66f80a5a72e1cb76b34d43"
+-checksum = "46c5e41b57b8bba42a04676d81cb89e9ee8e859a1a66f80a5a72e1cb76b34d43"
++checksum = "5dd9dc738b7a8311c7ade152424974d8115f2cdad61e8dab8dac9f2362298510"
  
  [[package]]
  name = "but"
-@@ -941,7 +939,7 @@ dependencies = [
-  "insta",
+@@ -795,7 +786,7 @@ dependencies = [
+  "gitbutler-stack",
+  "gix",
+  "itertools",
+- "reqwest 0.12.24",
++ "reqwest 0.12.27",
+  "rmcp",
+  "schemars 1.1.0",
+  "serde",
+@@ -975,7 +966,7 @@ dependencies = [
+  "parking_lot",
   "serde",
   "serde_json",
-- "toml",
-+ "toml 0.8.23",
+- "toml 0.9.8",
++ "toml 0.9.10+spec-1.1.0",
   "tracing",
+  "ts-rs",
   "uuid",
- ]
-@@ -986,7 +984,7 @@ dependencies = [
-  "petgraph 0.8.2",
+@@ -1089,7 +1080,7 @@ dependencies = [
+  "anyhow",
+  "gix",
   "serde",
-  "termtree",
-- "toml",
-+ "toml 0.8.23",
-  "tracing",
+- "toml 0.9.8",
++ "toml 0.9.10+spec-1.1.0",
+  "walkdir",
  ]
  
-@@ -1008,7 +1006,7 @@ dependencies = [
+@@ -1122,7 +1113,7 @@ dependencies = [
+  "gitbutler-user",
+  "http 1.4.0",
+  "octorust",
+- "reqwest 0.12.24",
++ "reqwest 0.12.27",
   "serde",
-  "serde-error",
   "serde_json",
-- "toml",
-+ "toml 0.8.23",
+ ]
+@@ -1205,7 +1196,7 @@ dependencies = [
+  "itertools",
+  "md5",
+  "serde",
+- "toml 0.9.8",
++ "toml 0.9.10+spec-1.1.0",
   "tracing",
-  "uuid",
  ]
-@@ -1057,7 +1055,7 @@ dependencies = [
-  "insta",
+ 
+@@ -1256,7 +1247,7 @@ dependencies = [
+  "petgraph",
   "serde",
   "tempfile",
-- "toml",
-+ "toml 0.8.23",
+- "toml 0.9.8",
++ "toml 0.9.10+spec-1.1.0",
   "tracing",
  ]
  
-@@ -1275,9 +1273,9 @@ dependencies = [
- 
- [[package]]
- name = "bytemuck"
--version = "1.23.0"
-+version = "1.23.2"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "9134a6ef01ce4b366b50689c94f82c14bc72bc5d0386829828a2e2752ef7958c"
-+checksum = "3995eaeebcdf32f91f980d360f78732ddc061097ab4e39991ae7a6ace9194677"
- 
- [[package]]
- name = "byteorder"
-@@ -1346,9 +1344,9 @@ dependencies = [
+@@ -1598,9 +1589,9 @@ dependencies = [
  
  [[package]]
  name = "camino"
--version = "1.1.9"
-+version = "1.1.11"
+-version = "1.2.1"
++version = "1.2.2"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "8b96ec4966b5813e2c0507c1f86115c8c5abaadc3980879c3424042a02fd1ad3"
-+checksum = "5d07aa9a93b00c76f71bc35d598bed923f6d4f3a9ca5c24b7737ae1a292841c0"
+-checksum = "276a59bf2b2c967788139340c9f0c5b12d7fd6630315c15c217e559de85d2609"
++checksum = "e629a66d692cb9ff1a1c664e41771b3dcaf961985a9774c0eb0bd1b51cf60a48"
  dependencies = [
-  "serde",
+  "serde_core",
  ]
-@@ -1378,12 +1376,12 @@ dependencies = [
- 
- [[package]]
- name = "cargo_toml"
--version = "0.22.1"
-+version = "0.22.3"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "02260d489095346e5cafd04dea8e8cb54d1d74fcd759022a9b72986ebe9a1257"
-+checksum = "374b7c592d9c00c1f4972ea58390ac6b18cbb6ab79011f3bdc90a0b82ca06b77"
+@@ -1635,7 +1626,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "374b7c592d9c00c1f4972ea58390ac6b18cbb6ab79011f3bdc90a0b82ca06b77"
  dependencies = [
   "serde",
-- "toml",
-+ "toml 0.9.5",
+- "toml 0.9.8",
++ "toml 0.9.10+spec-1.1.0",
  ]
  
  [[package]]
-@@ -1397,9 +1395,9 @@ dependencies = [
+@@ -1649,9 +1640,9 @@ dependencies = [
  
  [[package]]
  name = "cc"
--version = "1.2.23"
-+version = "1.2.31"
+-version = "1.2.48"
++version = "1.2.50"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "5f4ac86a9e5bc1e2b3449ab9d7d3a6a405e3d1bb28d7b9be8614f55846ae3766"
-+checksum = "c3a42d84bb6b69d3a8b3eaacf0d88f179e1929695e1ad012b6cf64d9caaa5fd2"
+-checksum = "c481bdbf0ed3b892f6f806287d72acd515b352a4ec27a208489b8c1bc839633a"
++checksum = "9f50d563227a1c37cc0a263f64eca3334388c01c5e4c4861a9def205c614383c"
  dependencies = [
+  "find-msvc-tools",
   "jobserver",
-  "libc",
-@@ -1435,9 +1433,9 @@ dependencies = [
- 
- [[package]]
- name = "cfg-if"
--version = "1.0.0"
-+version = "1.0.1"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "baf1de4339761588bc0619e3cbc0120ee582ebb74b53b4efbf79117bd2da40fd"
-+checksum = "9555578bc9e57714c812a1f84e4fc5b4d21fcb063490c624de019f7464c91268"
- 
- [[package]]
- name = "cfg_aliases"
-@@ -1472,9 +1470,9 @@ dependencies = [
- 
- [[package]]
- name = "clap"
--version = "4.5.42"
-+version = "4.5.43"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "ed87a9d530bb41a67537289bafcac159cb3ee28460e0a4571123d2a778a6a882"
-+checksum = "50fd97c9dc2399518aa331917ac6f274280ec5eb34e555dd291899745c48ec6f"
- dependencies = [
-  "clap_builder",
-  "clap_derive",
-@@ -1482,9 +1480,9 @@ dependencies = [
+@@ -1758,9 +1749,9 @@ dependencies = [
  
  [[package]]
- name = "clap_builder"
--version = "4.5.42"
-+version = "4.5.43"
+ name = "clap_complete"
+-version = "4.5.61"
++version = "4.5.62"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "64f4f3f3c77c94aff3c7e9aac9a2ca1974a5adf392a8bb751e827d6d127ab966"
-+checksum = "c35b5830294e1fa0462034af85cc95225a4cb07092c088c55bda3147cfcd8f65"
+-checksum = "39615915e2ece2550c0149addac32fb5bd312c657f43845bb9088cb9c8a7c992"
++checksum = "004eef6b14ce34759aa7de4aea3217e368f463f46a3ed3764ca4b5a4404003b4"
  dependencies = [
-  "anstream",
-  "anstyle",
-@@ -1501,20 +1499,20 @@ dependencies = [
-  "heck 0.5.0",
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
+  "clap",
+ ]
+@@ -2000,6 +1991,24 @@ dependencies = [
+  "url",
  ]
  
++[[package]]
++name = "cookie_store"
++version = "0.22.0"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "3fc4bff745c9b4c7fb1e97b25d13153da2bc7796260141df62378998d070207f"
++dependencies = [
++ "cookie",
++ "document-features",
++ "idna",
++ "log",
++ "publicsuffix",
++ "serde",
++ "serde_derive",
++ "serde_json",
++ "time",
++ "url",
++]
++
  [[package]]
- name = "clap_lex"
--version = "0.7.4"
-+version = "0.7.5"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "f46ad14479a25103f283c0f10005961cf086d8dc42205bb44c46ac563475dca6"
-+checksum = "b94f61472cee1439c0b966b47e3aca9ae07e45d070759512cd390ea2bebc6675"
+ name = "core-foundation"
+ version = "0.9.4"
+@@ -2309,9 +2318,9 @@ checksum = "be1e0bca6c3637f992fc1cc7cbc52a78c1ef6db076dbf1059c4323d6a2048376"
  
  [[package]]
- name = "clipboard-win"
--version = "5.4.0"
-+version = "5.4.1"
+ name = "dbus"
+-version = "0.9.9"
++version = "0.9.10"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "15efe7a882b08f34e38556b14f2fb3daa98769d06c7f0c1b076dfd0d983bc892"
-+checksum = "bde03770d3df201d4fb868f2c9c59e66a3e4e2bd06692a0fe701e7103c7e84d4"
+-checksum = "190b6255e8ab55a7b568df5a883e9497edc3e4821c06396612048b430e5ad1e9"
++checksum = "21b3aa68d7e7abee336255bd7248ea965cc393f3e70411135a6f6a4b651345d4"
  dependencies = [
-  "error-code",
- ]
-@@ -1527,14 +1525,14 @@ checksum = "cbd0f76e066e64fdc5631e3bb46381254deab9ef1158292f27c8c57e3bf3fe59"
- 
- [[package]]
- name = "cocoa"
--version = "0.26.0"
-+version = "0.26.1"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "f79398230a6e2c08f5c9760610eb6924b52aa9e7950a619602baba59dcbbdbb2"
-+checksum = "ad36507aeb7e16159dfe68db81ccc27571c3ccd4b76fb2fb72fc59e7a4b1b64c"
- dependencies = [
-  "bitflags 2.9.1",
-  "block",
-  "cocoa-foundation",
-- "core-foundation 0.10.0",
-+ "core-foundation 0.10.1",
-  "core-graphics",
-  "foreign-types 0.5.0",
   "libc",
-@@ -1543,23 +1541,22 @@ dependencies = [
+  "libdbus-sys",
+@@ -2403,18 +2412,18 @@ dependencies = [
  
  [[package]]
- name = "cocoa-foundation"
--version = "0.2.0"
-+version = "0.2.1"
+ name = "deser-hjson"
+-version = "2.2.4"
++version = "2.2.5"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "e14045fb83be07b5acf1c0884b2180461635b433455fa35d1cd6f17f1450679d"
-+checksum = "81411967c50ee9a1fc11365f8c585f863a22a9697c89239c452292c40ba79b0d"
- dependencies = [
-  "bitflags 2.9.1",
-  "block",
-- "core-foundation 0.10.0",
-+ "core-foundation 0.10.1",
-  "core-graphics-types",
-- "libc",
-  "objc",
+-checksum = "7d94aac4095c08ded7e4b9ba7fc2b2929f11b94bb96897ca188b0f64e01688e1"
++checksum = "1fbc1498156ddf9adc2eb251c1697b3a0dea599c94fb8cf1313f986adcc70f6e"
+ dependencies = [
+  "serde",
  ]
  
  [[package]]
- name = "colorchoice"
--version = "1.0.3"
-+version = "1.0.4"
+ name = "diesel"
+-version = "2.3.4"
++version = "2.3.5"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "5b63caa9aa9397e2d9480a9b13673856c78d8ac123288526c37d7839f2a86990"
-+checksum = "b05b61dc5112cbb17e4b6cd61790d9845d13888356391624cbe7e41efeac1e75"
- 
- [[package]]
- name = "colored"
-@@ -1705,9 +1702,9 @@ dependencies = [
+-checksum = "0c415189028b232660655e4893e8bc25ca7aee8e96888db66d9edb400535456a"
++checksum = "e130c806dccc85428c564f2dc5a96e05b6615a27c9a28776bd7761a9af4bb552"
+ dependencies = [
+  "chrono",
+  "diesel_derives",
+@@ -2426,9 +2435,9 @@ dependencies = [
  
  [[package]]
- name = "core-foundation"
--version = "0.10.0"
-+version = "0.10.1"
+ name = "diesel_derives"
+-version = "2.3.5"
++version = "2.3.6"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "b55271e5c8c478ad3f38ad24ef34923091e0548492a266d19b3c0b4d82574c63"
-+checksum = "b2a6cd9ae233e7f62ba4e9353e81a88df7fc8a5987b8d445b4d90c879bd156f6"
+-checksum = "8587cbca3c929fb198e7950d761d31ca72b80aa6e07c1b7bec5879d187720436"
++checksum = "c30b2969f923fa1f73744b92bb7df60b858df8832742d9a3aceb79236c0be1d2"
  dependencies = [
-  "core-foundation-sys",
-  "libc",
-@@ -1726,7 +1723,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "fa95a34622365fa5bbf40b20b75dba8dfa8c94c734aea8ac9a5ca38af14316f1"
- dependencies = [
-  "bitflags 2.9.1",
-- "core-foundation 0.10.0",
-+ "core-foundation 0.10.1",
-  "core-graphics-types",
-  "foreign-types 0.5.0",
-  "libc",
-@@ -1739,7 +1736,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "3d44a101f213f6c4cdc1853d4b78aef6db6bdfa3468798cc1d9912f4735013eb"
+  "diesel_table_macro_syntax",
+  "dsl_auto_type",
+@@ -2558,9 +2567,9 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "89a09f22a6c6069a18470eb92d2298acf25463f14256d24778e1230d789a2aec"
  dependencies = [
-  "bitflags 2.9.1",
-- "core-foundation 0.10.0",
-+ "core-foundation 0.10.1",
+  "bitflags 2.10.0",
+- "block2 0.6.2",
++ "block2",
   "libc",
- ]
- 
-@@ -1825,7 +1822,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "13b588ba4ac1a99f7f2964d24b3d896ddc6bf847ee3855dbd4366f058cfcd331"
- dependencies = [
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
+- "objc2 0.6.3",
++ "objc2",
  ]
  
  [[package]]
-@@ -1835,29 +1832,29 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "32a2785755761f3ddc1492979ce1e48d2c00d09311c39e4466429188f3dd6501"
- dependencies = [
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
+@@ -2585,9 +2594,9 @@ dependencies = [
  
  [[package]]
- name = "curl"
--version = "0.4.47"
-+version = "0.4.48"
+ name = "dlopen2"
+-version = "0.8.0"
++version = "0.8.2"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "d9fb4d13a1be2b58f14d60adba57c9834b78c62fd86c3e76a148f732686e9265"
-+checksum = "9e2d5c8f48d9c0c23250e52b55e82a6ab4fdba6650c931f5a0a57a43abda812b"
+-checksum = "b54f373ccf864bf587a89e880fb7610f8d73f3045f13580948ccbcaff26febff"
++checksum = "5e2c5bd4158e66d1e215c49b837e11d62f3267b30c92f1d171c4d3105e3dc4d4"
  dependencies = [
-  "curl-sys",
+  "dlopen2_derive",
   "libc",
-  "openssl-probe",
-  "openssl-sys",
-  "schannel",
-- "socket2 0.5.9",
-- "windows-sys 0.52.0",
-+ "socket2 0.5.10",
-+ "windows-sys 0.59.0",
- ]
+@@ -2597,9 +2606,9 @@ dependencies = [
  
  [[package]]
- name = "curl-sys"
--version = "0.4.80+curl-8.12.1"
-+version = "0.4.82+curl-8.14.1"
+ name = "dlopen2_derive"
+-version = "0.4.1"
++version = "0.4.3"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "55f7df2eac63200c3ab25bde3b2268ef2ee56af3d238e76d61f01c3c49bff734"
-+checksum = "c4d63638b5ec65f1a4ae945287b3fd035be4554bbaf211901159c9a2a74fb5be"
- dependencies = [
-  "cc",
-  "libc",
-@@ -1865,7 +1862,7 @@ dependencies = [
-  "openssl-sys",
-  "pkg-config",
-  "vcpkg",
-- "windows-sys 0.52.0",
-+ "windows-sys 0.59.0",
- ]
- 
- [[package]]
-@@ -1889,7 +1886,7 @@ dependencies = [
-  "proc-macro2",
-  "quote",
-  "strsim",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
- 
- [[package]]
-@@ -1900,7 +1897,7 @@ checksum = "fc34b93ccb385b40dc71c6fceac4b2ad23662c7eeb248cf10d529b7e055b6ead"
- dependencies = [
-  "darling_core",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
- 
- [[package]]
-@@ -1982,7 +1979,7 @@ checksum = "30542c1ad912e0e3d22a1935c290e12e8a29d704a420177a31faad4a601a0800"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
- 
- [[package]]
-@@ -2003,7 +2000,7 @@ dependencies = [
-  "darling",
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
- 
- [[package]]
-@@ -2013,7 +2010,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "ab63b0e2bf4d5928aff72e83a7dace85d7bba5fe12dcc3c5a572d78caffd3f3c"
+-checksum = "788160fb30de9cdd857af31c6a2675904b16ece8fc2737b2c7127ba368c9d0f4"
++checksum = "0fbbb781877580993a8707ec48672673ec7b81eeba04cfd2310bd28c08e47c8f"
  dependencies = [
-  "derive_builder_core",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
- 
- [[package]]
-@@ -2026,7 +2023,7 @@ dependencies = [
   "proc-macro2",
   "quote",
+@@ -2701,7 +2710,7 @@ dependencies = [
+  "cc",
+  "memchr",
   "rustc_version",
-- "syn 2.0.101",
-+ "syn 2.0.104",
+- "toml 0.9.8",
++ "toml 0.9.10+spec-1.1.0",
+  "vswhom",
+  "winreg 0.55.0",
  ]
+@@ -2729,9 +2738,9 @@ dependencies = [
  
  [[package]]
-@@ -2052,15 +2049,15 @@ dependencies = [
+ name = "endi"
+-version = "1.1.0"
++version = "1.1.1"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "a3d8a32ae18130a3c84dd492d4215c3d913c3b07c6b63c2eb3eb7ff1101ab7bf"
++checksum = "66b7e2430c6dff6a955451e2cfc438f09cea1965a9d6f87f7e3b90decc014099"
  
  [[package]]
- name = "diesel_derives"
--version = "2.2.5"
-+version = "2.2.7"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "68d4216021b3ea446fd2047f5c8f8fe6e98af34508a254a01e4d6bc1e844f84d"
-+checksum = "1b96984c469425cb577bf6f17121ecb3e4fe1e81de5d8f780dd372802858d756"
- dependencies = [
-  "diesel_table_macro_syntax",
-  "dsl_auto_type",
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
+ name = "enumflags2"
+@@ -2902,14 +2911,6 @@ dependencies = [
+  "windows-sys 0.60.2",
  ]
  
+-[[package]]
+-name = "file-id"
+-version = "0.2.3"
+-source = "git+https://github.com/notify-rs/notify?rev=978fe719b066a8ce76b9a9d346546b1569eecfb6#978fe719b066a8ce76b9a9d346546b1569eecfb6"
+-dependencies = [
+- "windows-sys 0.60.2",
+-]
+-
  [[package]]
-@@ -2080,7 +2077,7 @@ version = "0.2.0"
+ name = "filetime"
+ version = "0.2.26"
+@@ -3292,7 +3293,7 @@ version = "1.1.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "209c735641a413bc68c4923a9d6ad4bcb3ca306b794edaa7eb0b3228a99ffb25"
+ checksum = "1bd49230192a3797a9a4d6abe9b3eed6f7fa4c8a8a4947977c6f80025f92cbd8"
  dependencies = [
-- "syn 2.0.101",
-+ "syn 2.0.104",
+- "rustix 1.1.2",
++ "rustix",
+  "windows-link 0.2.1",
  ]
  
+@@ -3398,9 +3399,9 @@ dependencies = [
+ 
  [[package]]
-@@ -2162,7 +2159,7 @@ checksum = "e01a3366d27ee9890022452ee61b2b63a67e6f13f58900b651ff5665f0bb1fab"
+ name = "git2"
+-version = "0.20.2"
++version = "0.20.3"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "2deb07a133b1520dc1a5690e9bd08950108873d7ed5de38dcc74d3b5ebffa110"
++checksum = "3e2b37e2f62729cdada11f0e6b3b6fe383c69c29fc619e391223e12856af308c"
  dependencies = [
+  "bitflags 2.10.0",
   "libc",
-  "option-ext",
-- "redox_users 0.5.0",
-+ "redox_users 0.5.2",
-  "windows-sys 0.60.2",
- ]
- 
-@@ -2190,6 +2187,8 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "89a09f22a6c6069a18470eb92d2298acf25463f14256d24778e1230d789a2aec"
- dependencies = [
-  "bitflags 2.9.1",
-+ "block2 0.6.1",
-+ "libc",
-  "objc2 0.6.1",
- ]
- 
-@@ -2201,7 +2200,7 @@ checksum = "97369cbbc041bc366949bc74d34658d6cda5621039731c6310521892a3a20ae0"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
- 
- [[package]]
-@@ -2210,7 +2209,7 @@ version = "0.5.2"
- source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "330c60081dcc4c72131f8eb70510f1ac07223e5d4163db481a04a0befcffa412"
- dependencies = [
-- "libloading",
-+ "libloading 0.8.8",
- ]
- 
- [[package]]
-@@ -2227,13 +2226,13 @@ dependencies = [
- 
- [[package]]
- name = "dlopen2_derive"
--version = "0.4.0"
-+version = "0.4.1"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "f2b99bf03862d7f545ebc28ddd33a665b50865f4dfd84031a393823879bd4c54"
-+checksum = "788160fb30de9cdd857af31c6a2675904b16ece8fc2737b2c7127ba368c9d0f4"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
- 
- [[package]]
-@@ -2277,7 +2276,7 @@ dependencies = [
-  "heck 0.5.0",
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
- 
- [[package]]
-@@ -2303,9 +2302,9 @@ checksum = "92773504d58c093f6de2459af4af33faa518c13451eb8f2b5698ed3d36e7c813"
- 
- [[package]]
- name = "dyn-clone"
--version = "1.0.19"
-+version = "1.0.20"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "1c7a8fb8a9fbf66c1f703fe16184d10ca0ee9d23be5b4436400408ba54a95005"
-+checksum = "d0881ea181b1df73ff77ffaaf9c7544ecc11e82fba9b5f27b262a3c73a332555"
- 
- [[package]]
- name = "either"
-@@ -2315,16 +2314,16 @@ checksum = "48c757948c5ede0e46177b7add2e67155f70e33c07fea8284df6576da70b3719"
- 
- [[package]]
- name = "embed-resource"
--version = "3.0.2"
-+version = "3.0.5"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "7fbc6e0d8e0c03a655b53ca813f0463d2c956bc4db8138dbc89f120b066551e3"
-+checksum = "4c6d81016d6c977deefb2ef8d8290da019e27cc26167e102185da528e6c0ab38"
- dependencies = [
-  "cc",
-  "memchr",
-  "rustc_version",
-- "toml",
-+ "toml 0.9.5",
-  "vswhom",
-- "winreg 0.52.0",
-+ "winreg 0.55.0",
- ]
- 
- [[package]]
-@@ -2356,9 +2355,9 @@ checksum = "a3d8a32ae18130a3c84dd492d4215c3d913c3b07c6b63c2eb3eb7ff1101ab7bf"
- 
- [[package]]
- name = "enumflags2"
--version = "0.7.11"
-+version = "0.7.12"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "ba2f4b465f5318854c6f8dd686ede6c0a9dc67d4b1ac241cf0eb51521a309147"
-+checksum = "1027f7680c853e056ebcec683615fb6fbbc07dbaa13b4d5d9442b146ded4ecef"
- dependencies = [
-  "enumflags2_derive",
-  "serde",
-@@ -2366,13 +2365,13 @@ dependencies = [
- 
- [[package]]
- name = "enumflags2_derive"
--version = "0.7.11"
-+version = "0.7.12"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "fc4caf64a58d7a6d65ab00639b046ff54399a39f5f2554728895ace4b297cd79"
-+checksum = "67c78a4d8fdf9953a5c9d458f9efe940fd97a0cab0941c075a813ac594733827"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
- 
- [[package]]
-@@ -2403,12 +2402,12 @@ dependencies = [
- 
- [[package]]
- name = "errno"
--version = "0.3.12"
-+version = "0.3.13"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "cea14ef9355e3beab063703aa9dab15afd25f0667c341310c1e5274bb1d0da18"
-+checksum = "778e2ac28f6c47af28e4907f13ffd1e1ddbd400980a9abd7c8df189bf578a5ad"
- dependencies = [
-  "libc",
-- "windows-sys 0.59.0",
-+ "windows-sys 0.60.2",
- ]
- 
- [[package]]
-@@ -2419,9 +2418,9 @@ checksum = "dea2df4cf52843e0452895c455a1a2cfbb842a1e7329671acf418fdc53ed4c59"
- 
- [[package]]
- name = "event-listener"
--version = "5.4.0"
-+version = "5.4.1"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "3492acde4c3fc54c845eaab3eed8bd00c7a7d881f78bfc801e43a93dec1331ae"
-+checksum = "e13b66accf52311f30a0db42147dadea9850cb48cd070028831ae5f5d4b856ab"
- dependencies = [
-  "concurrent-queue",
-  "parking",
-@@ -2495,11 +2494,11 @@ dependencies = [
- 
- [[package]]
- name = "file-id"
--version = "0.2.2"
-+version = "0.2.3"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "6bc904b9bbefcadbd8e3a9fb0d464a9b979de6324c03b3c663e8994f46a5be36"
-+checksum = "e1fc6a637b6dc58414714eddd9170ff187ecb0933d4c7024d1abbd23a3cc26e9"
- dependencies = [
-- "windows-sys 0.52.0",
-+ "windows-sys 0.60.2",
- ]
- 
- [[package]]
-@@ -2528,9 +2527,9 @@ checksum = "1d674e81391d1e1ab681a28d99df07927c6d4aa5b027d7da16ba32d1d21ecd99"
- 
- [[package]]
- name = "flate2"
--version = "1.1.1"
-+version = "1.1.2"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "7ced92e76e966ca2fd84c8f7aa01a4aea65b0eb6648d72f7c8f3e2764a67fece"
-+checksum = "4a3d7db9596fecd151c5f638c0ee5d5bd487b6e0ea232e5dc96d5250f6f94b1d"
- dependencies = [
-  "crc32fast",
-  "libz-rs-sys",
-@@ -2588,7 +2587,7 @@ checksum = "1a5c6c585bc94aaf2c7b51dd4c2ba22680844aba4c687be581871a6f518c5742"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
- 
- [[package]]
-@@ -2703,9 +2702,9 @@ checksum = "9e5c1b78ca4aae1ac06c48a526a655760685149f0d465d21f37abfe57ce075c6"
- 
- [[package]]
- name = "futures-lite"
--version = "2.6.0"
-+version = "2.6.1"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "f5edaec856126859abb19ed65f39e90fea3a9574b9707f13539acf4abf7eb532"
-+checksum = "f78e10609fe0e0b3f4157ffab1876319b5b0db102a2c60dc4626306dc46b44ad"
- dependencies = [
-  "fastrand",
-  "futures-core",
-@@ -2722,7 +2721,7 @@ checksum = "162ee34ebcb7c64a8abebc059ce0fee27c2262618d7b60ed8faf72fef13c3650"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
- 
- [[package]]
-@@ -2919,7 +2918,7 @@ dependencies = [
-  "cfg-if",
-  "js-sys",
-  "libc",
-- "wasi 0.11.0+wasi-snapshot-preview1",
-+ "wasi 0.11.1+wasi-snapshot-preview1",
-  "wasm-bindgen",
- ]
- 
-@@ -2997,7 +2996,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -3418,7 +3419,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "587d0dd757ea38f8a7b4761026162f6b9ab39e2cc7eba386852371841f5fe69b"
  dependencies = [
   "git2",
-- "gix-path 0.10.19",
+- "gix-path 0.10.22 (registry+https://github.com/rust-lang/crates.io-index)",
 + "gix-path",
   "log",
   "shellexpand",
-  "thiserror 2.0.12",
-@@ -3066,7 +3065,7 @@ dependencies = [
-  "serde-error",
-  "tempfile",
-  "tokio",
-- "toml",
-+ "toml 0.8.23",
-  "tracing",
-  "url",
- ]
-@@ -3235,7 +3234,7 @@ dependencies = [
-  "bstr",
+  "thiserror 2.0.17",
+@@ -3601,7 +3602,7 @@ name = "gitbutler-git"
+ version = "0.0.0"
+ dependencies = [
+  "anyhow",
+- "file-id 0.2.3 (git+https://github.com/notify-rs/notify?rev=978fe719b066a8ce76b9a9d346546b1569eecfb6)",
++ "file-id",
+  "futures",
   "gix",
-  "serde",
-- "toml",
-+ "toml 0.8.23",
-  "walkdir",
- ]
- 
-@@ -3318,7 +3317,7 @@ dependencies = [
+  "nix 0.30.1",
+@@ -3634,7 +3635,7 @@ name = "gitbutler-notify-debouncer"
+ version = "0.0.0"
+ dependencies = [
+  "deser-hjson",
+- "file-id 0.2.3 (registry+https://github.com/rust-lang/crates.io-index)",
++ "file-id",
+  "gitbutler-notify-debouncer",
+  "mock_instant",
+  "notify",
+@@ -3661,7 +3662,7 @@ dependencies = [
+  "gitbutler-stack",
   "gitbutler-testsupport",
-  "gix",
   "serde",
-- "toml",
-+ "toml 0.8.23",
+- "toml 0.9.8",
++ "toml 0.9.10+spec-1.1.0",
   "tracing",
+  "uuid",
  ]
- 
-@@ -3346,7 +3345,7 @@ dependencies = [
+@@ -3689,7 +3690,7 @@ dependencies = [
   "serde",
   "strum",
   "tempfile",
-- "toml",
-+ "toml 0.8.23",
+- "toml 0.9.8",
++ "toml 0.9.10+spec-1.1.0",
   "tracing",
  ]
  
-@@ -3429,7 +3428,7 @@ dependencies = [
+@@ -3764,7 +3765,7 @@ dependencies = [
   "serde_json",
   "tempfile",
-  "thiserror 2.0.12",
-- "toml",
-+ "toml 0.8.23",
+  "thiserror 2.0.17",
+- "toml 0.9.8",
++ "toml 0.9.10+spec-1.1.0",
   "tracing",
   "uuid",
  ]
-@@ -3506,7 +3505,7 @@ dependencies = [
+@@ -3817,7 +3818,7 @@ dependencies = [
   "itertools",
   "serde",
   "tempfile",
-- "toml",
-+ "toml 0.8.23",
+- "toml 0.9.8",
++ "toml 0.9.10+spec-1.1.0",
  ]
  
  [[package]]
-@@ -3729,15 +3728,16 @@ dependencies = [
+@@ -3996,54 +3997,55 @@ dependencies = [
+ 
  [[package]]
  name = "gix"
- version = "0.73.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.75.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.76.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "514c29cc879bdc0286b0cbc205585a49b252809eb86c69df4ce4f855ee75f635"
++checksum = "0da205378175c7e08c1d9357be8e6056c541d5907c29842d025b2a732ce06d52"
  dependencies = [
-- "gix-actor 0.35.3",
-+ "gix-actor",
-  "gix-attributes 0.27.0",
+- "gix-actor 0.36.0",
+- "gix-attributes 0.28.1",
++ "gix-actor 0.36.1",
++ "gix-attributes 0.29.0",
   "gix-command",
-  "gix-commitgraph 0.29.0",
+- "gix-commitgraph 0.30.1",
++ "gix-commitgraph 0.31.0",
   "gix-config",
   "gix-credentials",
-- "gix-date 0.10.4",
-+ "gix-date",
+- "gix-date 0.11.0",
++ "gix-date 0.11.1",
   "gix-diff",
   "gix-dir",
-  "gix-discover 0.41.0",
-@@ -3756,7 +3756,7 @@ dependencies = [
-  "gix-object 0.50.1",
+- "gix-discover 0.43.0",
+- "gix-features 0.44.1",
++ "gix-discover 0.44.0",
++ "gix-features 0.45.0",
+  "gix-filter",
+- "gix-fs 0.17.0",
+- "gix-glob 0.22.1",
+- "gix-hash 0.20.1",
+- "gix-hashtable 0.10.0",
+- "gix-ignore 0.17.1",
+- "gix-index 0.43.0",
+- "gix-lock 19.0.0",
++ "gix-fs 0.18.0",
++ "gix-glob 0.23.0",
++ "gix-hash 0.21.0",
++ "gix-hashtable 0.11.0",
++ "gix-ignore 0.18.0",
++ "gix-index 0.44.0",
++ "gix-lock 20.0.0",
+  "gix-mailmap",
+  "gix-merge",
+  "gix-negotiate",
+- "gix-object 0.52.0",
++ "gix-object 0.53.0",
   "gix-odb",
   "gix-pack",
-- "gix-path 0.10.20",
+- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 + "gix-path",
   "gix-pathspec",
   "gix-prompt",
   "gix-protocol",
-@@ -3769,12 +3769,12 @@ dependencies = [
+- "gix-ref 0.55.0",
++ "gix-ref 0.56.0",
+  "gix-refspec",
+  "gix-revision",
+- "gix-revwalk 0.23.0",
++ "gix-revwalk 0.24.0",
+  "gix-sec 0.12.2",
+  "gix-shallow",
   "gix-status",
   "gix-submodule",
-  "gix-tempfile 18.0.0",
-- "gix-trace 0.1.13 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-tempfile 19.0.1",
+- "gix-trace 0.1.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-tempfile 20.0.0",
 + "gix-trace",
   "gix-transport",
-  "gix-traverse 0.47.0",
+- "gix-traverse 0.49.0",
++ "gix-traverse 0.50.0",
   "gix-url",
-- "gix-utils 0.3.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-validate 0.10.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-utils 0.3.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-validate 0.10.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-worktree 0.44.0",
 + "gix-utils",
 + "gix-validate",
-  "gix-worktree 0.42.0",
++ "gix-worktree 0.45.0",
   "gix-worktree-state",
-  "once_cell",
-@@ -3783,28 +3783,15 @@ dependencies = [
-  "thiserror 2.0.12",
- ]
+  "serde",
+  "smallvec",
+@@ -4058,7 +4060,7 @@ checksum = "987a51a7e66db6ef4dc030418eb2a42af6b913a79edd8670766122d8af3ba59e"
+ dependencies = [
+  "bstr",
+  "gix-date 0.10.7",
+- "gix-utils 0.3.1 (registry+https://github.com/rust-lang/crates.io-index)",
++ "gix-utils",
+  "itoa",
+  "thiserror 2.0.17",
+  "winnow 0.7.14",
+@@ -4066,12 +4068,13 @@ dependencies = [
  
--[[package]]
--name = "gix-actor"
--version = "0.35.2"
--source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "58ebbb8f41071c7cf318a0b1db667c34e1df49db7bf387d282a4e61a3b97882c"
--dependencies = [
-- "bstr",
-- "gix-date 0.10.3",
-- "gix-utils 0.3.0 (registry+https://github.com/rust-lang/crates.io-index)",
-- "itoa",
-- "thiserror 2.0.12",
-- "winnow 0.7.12",
--]
--
  [[package]]
  name = "gix-actor"
- version = "0.35.3"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.36.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.36.1"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "d1b1ec302f8dc059df125ed46dfdc7e9d33fe7724df19843aea53b5ffd32d5bb"
++checksum = "636ca0d7bf8f7ad8ba84a5dda8312c8944b275be09d88b072e08f57d3e47c1e8"
  dependencies = [
   "bstr",
-- "gix-date 0.10.4",
-- "gix-utils 0.3.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+ "gix-date",
+- "gix-date 0.11.0",
+- "gix-utils 0.3.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-date 0.11.1",
 + "gix-utils",
   "itoa",
   "serde",
-  "thiserror 2.0.12",
-@@ -3819,9 +3806,9 @@ checksum = "6f50d813d5c2ce9463ba0c29eea90060df08e38ad8f34b8a192259f8bce5c078"
+  "thiserror 2.0.17",
+@@ -4086,9 +4089,9 @@ checksum = "6f50d813d5c2ce9463ba0c29eea90060df08e38ad8f34b8a192259f8bce5c078"
  dependencies = [
   "bstr",
   "gix-glob 0.20.1",
-- "gix-path 0.10.19",
-- "gix-quote 0.6.0 (registry+https://github.com/rust-lang/crates.io-index)",
-- "gix-trace 0.1.13 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-path 0.10.22 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-quote 0.6.1 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-trace 0.1.15 (registry+https://github.com/rust-lang/crates.io-index)",
 + "gix-path",
 + "gix-quote",
 + "gix-trace",
   "kstring",
   "smallvec",
-  "thiserror 2.0.12",
-@@ -3831,13 +3818,14 @@ dependencies = [
+  "thiserror 2.0.17",
+@@ -4097,14 +4100,15 @@ dependencies = [
+ 
  [[package]]
  name = "gix-attributes"
- version = "0.27.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.28.1"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.29.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "45442188216d08a5959af195f659cb1f244a50d7d2d0c3873633b1cd7135f638"
++checksum = "f47dabf8a50f1558c3a55d978440c7c4f22f87ac897bef03b4edbc96f6115966"
  dependencies = [
   "bstr",
-  "gix-glob 0.21.0",
-- "gix-path 0.10.20",
-- "gix-quote 0.6.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-trace 0.1.13 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-glob 0.22.1",
+- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-quote 0.6.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-trace 0.1.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-glob 0.23.0",
 + "gix-path",
 + "gix-quote",
 + "gix-trace",
   "kstring",
   "serde",
   "smallvec",
-@@ -3854,14 +3842,6 @@ dependencies = [
-  "thiserror 2.0.12",
+@@ -4121,14 +4125,6 @@ dependencies = [
+  "thiserror 2.0.17",
  ]
  
 -[[package]]
 -name = "gix-bitmap"
--version = "0.2.14"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.2.15"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
 -dependencies = [
-- "thiserror 2.0.12",
+- "thiserror 2.0.17",
 -]
 -
  [[package]]
  name = "gix-chunk"
- version = "0.4.11"
-@@ -3871,23 +3851,16 @@ dependencies = [
-  "thiserror 2.0.12",
+ version = "0.4.12"
+@@ -4138,23 +4134,16 @@ dependencies = [
+  "thiserror 2.0.17",
  ]
  
 -[[package]]
 -name = "gix-chunk"
--version = "0.4.11"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.4.12"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
 -dependencies = [
-- "thiserror 2.0.12",
+- "thiserror 2.0.17",
 -]
 -
  [[package]]
  name = "gix-command"
- version = "0.6.2"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+ version = "0.6.3"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "6b31b65ca48a352ae86312b27a514a0c661935f96b481ac8b4371f65815eb196"
++checksum = "095c8367c9dc4872a7706fbc39c7f34271b88b541120a4365ff0e36366f66e62"
  dependencies = [
   "bstr",
-- "gix-path 0.10.20",
-- "gix-quote 0.6.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-trace 0.1.13 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-quote 0.6.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-trace 0.1.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 + "gix-path",
 + "gix-quote",
 + "gix-trace",
   "shell-words",
  ]
  
-@@ -3898,7 +3871,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -4165,7 +4154,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "e05050fd6caa6c731fe3bd7f9485b3b520be062d3d139cb2626e052d6c127951"
  dependencies = [
   "bstr",
-- "gix-chunk 0.4.11 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-chunk 0.4.12 (registry+https://github.com/rust-lang/crates.io-index)",
 + "gix-chunk",
   "gix-hash 0.18.0",
   "memmap2",
-  "thiserror 2.0.12",
-@@ -3907,10 +3880,11 @@ dependencies = [
+  "thiserror 2.0.17",
+@@ -4173,12 +4162,13 @@ dependencies = [
+ 
  [[package]]
  name = "gix-commitgraph"
- version = "0.29.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.30.1"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.31.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "6bb23121e952f43a5b07e3e80890336cb847297467a410475036242732980d06"
++checksum = "efdcba8048045baf15225daf949d597c3e6183d130245e22a7fbd27084abe63a"
  dependencies = [
   "bstr",
-- "gix-chunk 0.4.11 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-chunk 0.4.12 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-hash 0.20.1",
 + "gix-chunk",
-  "gix-hash 0.19.0",
++ "gix-hash 0.21.0",
   "memmap2",
   "serde",
-@@ -3920,13 +3894,14 @@ dependencies = [
+  "thiserror 2.0.17",
+@@ -4186,15 +4176,16 @@ dependencies = [
+ 
  [[package]]
  name = "gix-config"
- version = "0.46.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.48.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.49.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "5dfb898c5b695fd4acfc3c0ab638525a65545d47706064dcf7b5ead6cdb136c0"
++checksum = "7f15f96a354d296b505575870c4ebe279552a67132b61223869181d11894859d"
  dependencies = [
   "bstr",
   "gix-config-value",
-  "gix-features 0.43.1",
-  "gix-glob 0.21.0",
-- "gix-path 0.10.20",
+- "gix-features 0.44.1",
+- "gix-glob 0.22.1",
+- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-ref 0.55.0",
++ "gix-features 0.45.0",
++ "gix-glob 0.23.0",
 + "gix-path",
-  "gix-ref 0.53.0",
-  "gix-sec 0.12.0",
++ "gix-ref 0.56.0",
+  "gix-sec 0.12.2",
   "memchr",
-@@ -3940,11 +3915,12 @@ dependencies = [
+  "smallvec",
+@@ -4205,29 +4196,31 @@ dependencies = [
+ 
  [[package]]
  name = "gix-config-value"
- version = "0.15.1"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.15.3"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.16.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "9f012703eb67e263c6c1fc96649fec47694dd3e5d2a91abfc65e4a6a6dc85309"
++checksum = "2409cffa4fe8b303847d5b6ba8df9da9ba65d302fc5ee474ea0cac5afde79840"
  dependencies = [
-  "bitflags 2.9.1",
+  "bitflags 2.10.0",
   "bstr",
-- "gix-path 0.10.20",
+- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 + "gix-path",
   "libc",
-  "thiserror 2.0.12",
+  "thiserror 2.0.17",
  ]
-@@ -3952,38 +3928,27 @@ dependencies = [
+ 
  [[package]]
  name = "gix-credentials"
- version = "0.30.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.32.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.33.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "0039dd3ac606dd80b16353a41b61fc237ca5cb8b612f67a9f880adfad4be4e05"
++checksum = "752cc9d771a65c0a6e7ac601848a08513e9e2b9e25804a354108305e2ef18c5a"
  dependencies = [
   "bstr",
   "gix-command",
   "gix-config-value",
-- "gix-date 0.10.4",
-- "gix-path 0.10.20",
-+ "gix-date",
+- "gix-date 0.11.0",
+- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-date 0.11.1",
 + "gix-path",
   "gix-prompt",
-  "gix-sec 0.12.0",
-- "gix-trace 0.1.13 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+  "gix-sec 0.12.2",
+- "gix-trace 0.1.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 + "gix-trace",
   "gix-url",
   "serde",
-  "thiserror 2.0.12",
- ]
+  "thiserror 2.0.17",
+@@ -4248,8 +4241,9 @@ dependencies = [
  
--[[package]]
--name = "gix-date"
--version = "0.10.3"
--source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "d7235bdf4d9d54a6901928e3a37f91c16f419e6957f520ed929c3d292b84226e"
--dependencies = [
-- "bstr",
-- "itoa",
-- "jiff",
-- "smallvec",
-- "thiserror 2.0.12",
--]
--
  [[package]]
  name = "gix-date"
- version = "0.10.4"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.11.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.11.1"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "467254054f8df1e85b5f73cb910602767b0122391d994302a091841ba43edfaa"
++checksum = "c0a1259955c76335c9d1a8c511811b10dbc800ffeeca3daea1e0aadd0c98f6b7"
  dependencies = [
   "bstr",
   "itoa",
-@@ -3996,7 +3961,8 @@ dependencies = [
+@@ -4261,43 +4255,45 @@ dependencies = [
+ 
  [[package]]
  name = "gix-diff"
- version = "0.53.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.55.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.56.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "de854852010d44a317f30c92d67a983e691c9478c8a3fb4117c1f48626bcdea8"
++checksum = "3ebc8f56f3300d3c5f98d927b11762ef98e35ddbf9ebf3bdbdb53dbc6d9cbb7e"
  dependencies = [
   "bstr",
-  "gix-attributes 0.27.0",
-@@ -4006,10 +3972,10 @@ dependencies = [
-  "gix-hash 0.19.0",
-  "gix-index 0.41.0",
-  "gix-object 0.50.1",
-- "gix-path 0.10.20",
+- "gix-attributes 0.28.1",
++ "gix-attributes 0.29.0",
+  "gix-command",
+  "gix-filter",
+- "gix-fs 0.17.0",
+- "gix-hash 0.20.1",
+- "gix-index 0.43.0",
+- "gix-object 0.52.0",
+- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-fs 0.18.0",
++ "gix-hash 0.21.0",
++ "gix-index 0.44.0",
++ "gix-object 0.53.0",
 + "gix-path",
   "gix-pathspec",
-  "gix-tempfile 18.0.0",
-- "gix-trace 0.1.13 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-tempfile 19.0.1",
+- "gix-trace 0.1.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-traverse 0.49.0",
+- "gix-worktree 0.44.0",
++ "gix-tempfile 20.0.0",
 + "gix-trace",
-  "gix-traverse 0.47.0",
-  "gix-worktree 0.42.0",
++ "gix-traverse 0.50.0",
++ "gix-worktree 0.45.0",
   "imara-diff",
-@@ -4019,7 +3985,8 @@ dependencies = [
+  "thiserror 2.0.17",
+ ]
+ 
  [[package]]
  name = "gix-dir"
- version = "0.15.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.17.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.18.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "dad34e4f373f94902df1ba1d2a1df3a1b29eacd15e316ac5972d842e31422dd7"
++checksum = "40d285a847a95b3c76c0f7b17143bdc68c917d3f9f772bfd4c83fbadb7497067"
  dependencies = [
   "bstr",
-  "gix-discover 0.41.0",
-@@ -4027,10 +3994,10 @@ dependencies = [
-  "gix-ignore 0.16.0",
-  "gix-index 0.41.0",
-  "gix-object 0.50.1",
-- "gix-path 0.10.20",
+- "gix-discover 0.43.0",
+- "gix-fs 0.17.0",
+- "gix-ignore 0.17.1",
+- "gix-index 0.43.0",
+- "gix-object 0.52.0",
+- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-discover 0.44.0",
++ "gix-fs 0.18.0",
++ "gix-ignore 0.18.0",
++ "gix-index 0.44.0",
++ "gix-object 0.53.0",
 + "gix-path",
   "gix-pathspec",
-- "gix-trace 0.1.13 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-utils 0.3.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-trace 0.1.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-utils 0.3.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-worktree 0.44.0",
 + "gix-trace",
 + "gix-utils",
-  "gix-worktree 0.42.0",
-  "thiserror 2.0.12",
++ "gix-worktree 0.45.0",
+  "thiserror 2.0.17",
  ]
-@@ -4045,7 +4012,7 @@ dependencies = [
+ 
+@@ -4311,7 +4307,7 @@ dependencies = [
   "dunce",
   "gix-fs 0.15.0",
   "gix-hash 0.18.0",
-- "gix-path 0.10.19",
+- "gix-path 0.10.22 (registry+https://github.com/rust-lang/crates.io-index)",
 + "gix-path",
   "gix-ref 0.52.1",
   "gix-sec 0.11.0",
-  "thiserror 2.0.12",
-@@ -4054,13 +4021,14 @@ dependencies = [
+  "thiserror 2.0.17",
+@@ -4319,15 +4315,16 @@ dependencies = [
+ 
  [[package]]
  name = "gix-discover"
- version = "0.41.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.43.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.44.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "ffb180c91ca1a2cf53e828bb63d8d8f8fa7526f49b83b33d7f46cbeb5d79d30a"
++checksum = "3f2fe2922c3358a93f5e5b62c1c6d856f59ed863f5fd2da1929f66567d3b0e12"
  dependencies = [
   "bstr",
   "dunce",
-  "gix-fs 0.16.0",
-  "gix-hash 0.19.0",
-- "gix-path 0.10.20",
+- "gix-fs 0.17.0",
+- "gix-hash 0.20.1",
+- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-ref 0.55.0",
++ "gix-fs 0.18.0",
++ "gix-hash 0.21.0",
 + "gix-path",
-  "gix-ref 0.53.0",
-  "gix-sec 0.12.0",
-  "thiserror 2.0.12",
-@@ -4072,9 +4040,9 @@ version = "0.42.1"
++ "gix-ref 0.56.0",
+  "gix-sec 0.12.2",
+  "thiserror 2.0.17",
+ ]
+@@ -4338,9 +4335,9 @@ version = "0.42.1"
  source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "56f4399af6ec4fd9db84dd4cf9656c5c785ab492ab40a7c27ea92b4241923fed"
  dependencies = [
-- "gix-path 0.10.19",
-- "gix-trace 0.1.13 (registry+https://github.com/rust-lang/crates.io-index)",
-- "gix-utils 0.3.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-path 0.10.22 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-trace 0.1.15 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-utils 0.3.1 (registry+https://github.com/rust-lang/crates.io-index)",
 + "gix-path",
 + "gix-trace",
 + "gix-utils",
   "libc",
   "prodash 29.0.2",
   "walkdir",
-@@ -4083,15 +4051,16 @@ dependencies = [
+@@ -4348,40 +4345,42 @@ dependencies = [
+ 
  [[package]]
  name = "gix-features"
- version = "0.43.1"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.44.1"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.45.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "cd1543cd9b8abcbcebaa1a666a5c168ee2cda4dea50d3961ee0e6d1c42f81e5b"
++checksum = "ba0ba40b1ca17f2cb3987c8d54e596aba924201cd8e5947098b441067e6686a0"
  dependencies = [
   "bytes",
   "crc32fast",
   "crossbeam-channel",
-  "flate2",
-- "gix-path 0.10.20",
-- "gix-trace 0.1.13 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-utils 0.3.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-trace 0.1.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-utils 0.3.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 + "gix-path",
 + "gix-trace",
 + "gix-utils",
   "libc",
+- "libz-rs-sys",
   "once_cell",
   "parking_lot",
-@@ -4103,7 +4072,8 @@ dependencies = [
+  "prodash 30.0.1",
+  "thiserror 2.0.17",
+  "walkdir",
++ "zlib-rs",
+ ]
+ 
  [[package]]
  name = "gix-filter"
- version = "0.20.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.22.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.23.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "aa6571a3927e7ab10f64279a088e0dae08e8da05547771796d7389bbe28ad9ff"
++checksum = "22c005832d42de07bacdef53d3b87f6067e765b9753f85788655a1b4a20fc2b6"
  dependencies = [
   "bstr",
   "encoding_rs",
-@@ -4112,10 +4082,10 @@ dependencies = [
-  "gix-hash 0.19.0",
-  "gix-object 0.50.1",
-  "gix-packetline-blocking",
-- "gix-path 0.10.20",
-- "gix-quote 0.6.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-trace 0.1.13 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-utils 0.3.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-attributes 0.28.1",
++ "gix-attributes 0.29.0",
+  "gix-command",
+- "gix-hash 0.20.1",
+- "gix-object 0.52.0",
++ "gix-hash 0.21.0",
++ "gix-object 0.53.0",
+  "gix-packetline",
+- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-quote 0.6.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-trace 0.1.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-utils 0.3.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 + "gix-path",
 + "gix-quote",
 + "gix-trace",
 + "gix-utils",
   "smallvec",
-  "thiserror 2.0.12",
+  "thiserror 2.0.17",
  ]
-@@ -4129,21 +4099,22 @@ dependencies = [
+@@ -4395,21 +4394,22 @@ dependencies = [
   "bstr",
   "fastrand",
   "gix-features 0.42.1",
-- "gix-path 0.10.19",
-- "gix-utils 0.3.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-path 0.10.22 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-utils 0.3.1 (registry+https://github.com/rust-lang/crates.io-index)",
 + "gix-path",
 + "gix-utils",
-  "thiserror 2.0.12",
+  "thiserror 2.0.17",
  ]
  
  [[package]]
  name = "gix-fs"
- version = "0.16.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.17.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.18.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "d793f71e955d18f228d20ec433dcce6d0e8577efcdfd11d72d09d7cc2758dfd1"
++checksum = "95b160a13547a64d67a02d894e4f5502a2a5f98635c89931f6bb9c7a4c80c7db"
  dependencies = [
   "bstr",
   "fastrand",
-  "gix-features 0.43.1",
-- "gix-path 0.10.20",
-- "gix-utils 0.3.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-features 0.44.1",
+- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-utils 0.3.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-features 0.45.0",
 + "gix-path",
 + "gix-utils",
-  "thiserror 2.0.12",
+  "thiserror 2.0.17",
  ]
  
-@@ -4156,18 +4127,19 @@ dependencies = [
-  "bitflags 2.9.1",
+@@ -4422,18 +4422,19 @@ dependencies = [
+  "bitflags 2.10.0",
   "bstr",
   "gix-features 0.42.1",
-- "gix-path 0.10.19",
+- "gix-path 0.10.22 (registry+https://github.com/rust-lang/crates.io-index)",
 + "gix-path",
  ]
  
  [[package]]
  name = "gix-glob"
- version = "0.21.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.22.1"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.23.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "b947db8366823e7a750c254f6bb29e27e17f27e457bf336ba79b32423db62cd5"
++checksum = "e8546300aee4c65c5862c22a3e321124a69b654a61a8b60de546a9284812b7e2"
  dependencies = [
-  "bitflags 2.9.1",
+  "bitflags 2.10.0",
   "bstr",
-  "gix-features 0.43.1",
-- "gix-path 0.10.20",
+- "gix-features 0.44.1",
+- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-features 0.45.0",
 + "gix-path",
   "serde",
  ]
  
-@@ -4186,7 +4158,8 @@ dependencies = [
+@@ -4451,11 +4452,12 @@ dependencies = [
+ 
  [[package]]
  name = "gix-hash"
- version = "0.19.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.20.1"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.21.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "251fad79796a731a2a7664d9ea95ee29a9e99474de2769e152238d4fdb69d50e"
++checksum = "0799db4b114b97da340a3acd6b65f4ef4d325a590acef867ab0e51729b8b761c"
  dependencies = [
   "faster-hex",
-  "gix-features 0.43.1",
-@@ -4209,7 +4182,8 @@ dependencies = [
+- "gix-features 0.44.1",
++ "gix-features 0.45.0",
+  "serde",
+  "sha1-checked",
+  "thiserror 2.0.17",
+@@ -4474,10 +4476,11 @@ dependencies = [
+ 
  [[package]]
  name = "gix-hashtable"
- version = "0.9.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.10.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.11.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "c35300b54896153e55d53f4180460931ccd69b7e8d2f6b9d6401122cdedc4f07"
++checksum = "222f7428636020bef272a87ed833ea48bf5fb3193f99852ae16fbb5a602bd2f0"
  dependencies = [
-  "gix-hash 0.19.0",
-  "hashbrown 0.15.4",
-@@ -4224,20 +4198,21 @@ checksum = "ae358c3c96660b10abc7da63c06788dfded603e717edbd19e38c6477911b71c8"
+- "gix-hash 0.20.1",
++ "gix-hash 0.21.0",
+  "hashbrown 0.16.1",
+  "parking_lot",
+ ]
+@@ -4490,20 +4493,21 @@ checksum = "ae358c3c96660b10abc7da63c06788dfded603e717edbd19e38c6477911b71c8"
  dependencies = [
   "bstr",
   "gix-glob 0.20.1",
-- "gix-path 0.10.19",
-- "gix-trace 0.1.13 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-path 0.10.22 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-trace 0.1.15 (registry+https://github.com/rust-lang/crates.io-index)",
 + "gix-path",
 + "gix-trace",
   "unicode-bom",
@@ -1417,25 +1022,27 @@ index 60b520f8d..8406c39d0 100644
  
  [[package]]
  name = "gix-ignore"
- version = "0.16.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.17.1"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.18.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "564d6fddf46e2c981f571b23d6ad40cb08bddcaf6fc7458b1d49727ad23c2870"
++checksum = "dfa727fdf54fd9fb53fa3fbb1a5c17172d3073e8e336bf155f3cac3e25b81b21"
  dependencies = [
   "bstr",
-  "gix-glob 0.21.0",
-- "gix-path 0.10.20",
-- "gix-trace 0.1.13 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-glob 0.22.1",
+- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-trace 0.1.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-glob 0.23.0",
 + "gix-path",
 + "gix-trace",
   "serde",
   "unicode-bom",
  ]
-@@ -4252,15 +4227,15 @@ dependencies = [
+@@ -4518,47 +4522,48 @@ dependencies = [
   "bstr",
   "filetime",
   "fnv",
-- "gix-bitmap 0.2.14 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-bitmap 0.2.15 (registry+https://github.com/rust-lang/crates.io-index)",
 + "gix-bitmap",
   "gix-features 0.42.1",
   "gix-fs 0.15.0",
@@ -1443,598 +1050,702 @@ index 60b520f8d..8406c39d0 100644
   "gix-lock 17.1.0",
   "gix-object 0.49.1",
   "gix-traverse 0.46.2",
-- "gix-utils 0.3.0 (registry+https://github.com/rust-lang/crates.io-index)",
-- "gix-validate 0.10.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-utils 0.3.1 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-validate 0.10.1 (registry+https://github.com/rust-lang/crates.io-index)",
 + "gix-utils",
 + "gix-validate",
   "hashbrown 0.14.5",
   "itoa",
   "libc",
-@@ -4273,21 +4248,22 @@ dependencies = [
+  "memmap2",
+- "rustix 1.1.2",
++ "rustix",
+  "smallvec",
+  "thiserror 2.0.17",
+ ]
+ 
  [[package]]
  name = "gix-index"
- version = "0.41.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.43.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.44.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "2af39fde3ce4ce11371d9ce826f2936ec347318f2d1972fe98c2e7134e267e25"
++checksum = "015374c00aff762bb21dafbb73a2267583392b320cb4aef156805838752a4152"
  dependencies = [
-  "bitflags 2.9.1",
+  "bitflags 2.10.0",
   "bstr",
   "filetime",
   "fnv",
-- "gix-bitmap 0.2.14 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-bitmap 0.2.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-features 0.44.1",
+- "gix-fs 0.17.0",
+- "gix-hash 0.20.1",
+- "gix-lock 19.0.0",
+- "gix-object 0.52.0",
+- "gix-traverse 0.49.0",
+- "gix-utils 0.3.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-validate 0.10.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 + "gix-bitmap",
-  "gix-features 0.43.1",
-  "gix-fs 0.16.0",
-  "gix-hash 0.19.0",
-  "gix-lock 18.0.0",
-  "gix-object 0.50.1",
-  "gix-traverse 0.47.0",
-- "gix-utils 0.3.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-validate 0.10.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-features 0.45.0",
++ "gix-fs 0.18.0",
++ "gix-hash 0.21.0",
++ "gix-lock 20.0.0",
++ "gix-object 0.53.0",
++ "gix-traverse 0.50.0",
 + "gix-utils",
 + "gix-validate",
-  "hashbrown 0.15.4",
+  "hashbrown 0.16.1",
   "itoa",
   "libc",
-@@ -4305,28 +4281,30 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+  "memmap2",
+- "rustix 1.1.2",
++ "rustix",
+  "serde",
+  "smallvec",
+  "thiserror 2.0.17",
+@@ -4571,67 +4576,71 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "570f8b034659f256366dc90f1a24924902f20acccd6a15be96d44d1269e7a796"
  dependencies = [
   "gix-tempfile 17.1.0",
-- "gix-utils 0.3.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-utils 0.3.1 (registry+https://github.com/rust-lang/crates.io-index)",
 + "gix-utils",
-  "thiserror 2.0.12",
+  "thiserror 2.0.17",
  ]
  
  [[package]]
  name = "gix-lock"
- version = "18.0.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "19.0.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "20.0.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "b9fa71da90365668a621e184eb5b979904471af1b3b09b943a84bc50e8ad42ed"
++checksum = "beefa8f90ef048ab98375217777c6e74c53c9639b0c2978ea1886c41e7005322"
  dependencies = [
-  "gix-tempfile 18.0.0",
-- "gix-utils 0.3.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-tempfile 19.0.1",
+- "gix-utils 0.3.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-tempfile 20.0.0",
 + "gix-utils",
-  "thiserror 2.0.12",
+  "thiserror 2.0.17",
  ]
  
  [[package]]
  name = "gix-mailmap"
- version = "0.27.2"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.28.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.28.1"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "9a8982e1874a2034d7dd481bcdd6a05579ba444bcda748511eb0f8e50eb10487"
++checksum = "b3b7272fbfa52a197c0c4ec857a2ffb5710c6265f258ba43a4860695d4bcea00"
  dependencies = [
   "bstr",
-- "gix-actor 0.35.3",
-- "gix-date 0.10.4",
-+ "gix-actor",
-+ "gix-date",
+- "gix-actor 0.36.0",
+- "gix-date 0.11.0",
++ "gix-actor 0.36.1",
++ "gix-date 0.11.1",
   "serde",
-  "thiserror 2.0.12",
+  "thiserror 2.0.17",
  ]
-@@ -4334,7 +4312,8 @@ dependencies = [
+ 
  [[package]]
  name = "gix-merge"
- version = "0.6.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.8.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.9.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "88c2580b4122a0c40de25f8f20a1817704b5f4e4798c78d29d4a89500af2da89"
++checksum = "4d27d44aac025200b77c00329c5a4c98b91254912c480cdf561bd772dd1d58c4"
  dependencies = [
   "bstr",
   "gix-command",
-@@ -4344,12 +4323,12 @@ dependencies = [
-  "gix-hash 0.19.0",
-  "gix-index 0.41.0",
-  "gix-object 0.50.1",
-- "gix-path 0.10.20",
-- "gix-quote 0.6.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+  "gix-diff",
+  "gix-filter",
+- "gix-fs 0.17.0",
+- "gix-hash 0.20.1",
+- "gix-index 0.43.0",
+- "gix-object 0.52.0",
+- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-quote 0.6.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-fs 0.18.0",
++ "gix-hash 0.21.0",
++ "gix-index 0.44.0",
++ "gix-object 0.53.0",
 + "gix-path",
 + "gix-quote",
   "gix-revision",
-  "gix-revwalk 0.21.0",
-  "gix-tempfile 18.0.0",
-- "gix-trace 0.1.13 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-revwalk 0.23.0",
+- "gix-tempfile 19.0.1",
+- "gix-trace 0.1.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-worktree 0.44.0",
++ "gix-revwalk 0.24.0",
++ "gix-tempfile 20.0.0",
 + "gix-trace",
-  "gix-worktree 0.42.0",
++ "gix-worktree 0.45.0",
   "imara-diff",
-  "thiserror 2.0.12",
-@@ -4358,11 +4337,12 @@ dependencies = [
+  "thiserror 2.0.17",
+ ]
+ 
  [[package]]
  name = "gix-negotiate"
- version = "0.21.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.23.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.24.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "1d58d4c9118885233be971e0d7a589f5cfb1a8bd6cb6e2ecfb0fc6b1b293c83b"
- dependencies = [
-  "bitflags 2.9.1",
-  "gix-commitgraph 0.29.0",
-- "gix-date 0.10.4",
-+ "gix-date",
-  "gix-hash 0.19.0",
-  "gix-object 0.50.1",
-  "gix-revwalk 0.21.0",
-@@ -4377,14 +4357,14 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "d957ca3640c555d48bb27f8278c67169fa1380ed94f6452c5590742524c40fbb"
- dependencies = [
-  "bstr",
-- "gix-actor 0.35.2",
-- "gix-date 0.10.3",
-+ "gix-actor",
-+ "gix-date",
++checksum = "0873ebf26bd54c5c8c83635dc1963ebf644d351601d6a0d3e5c712dffdace135"
+ dependencies = [
+  "bitflags 2.10.0",
+- "gix-commitgraph 0.30.1",
+- "gix-date 0.11.0",
+- "gix-hash 0.20.1",
+- "gix-object 0.52.0",
+- "gix-revwalk 0.23.0",
++ "gix-commitgraph 0.31.0",
++ "gix-date 0.11.1",
++ "gix-hash 0.21.0",
++ "gix-object 0.53.0",
++ "gix-revwalk 0.24.0",
+  "smallvec",
+  "thiserror 2.0.17",
+ ]
+@@ -4648,9 +4657,9 @@ dependencies = [
   "gix-features 0.42.1",
   "gix-hash 0.18.0",
   "gix-hashtable 0.8.1",
-- "gix-path 0.10.19",
-- "gix-utils 0.3.0 (registry+https://github.com/rust-lang/crates.io-index)",
-- "gix-validate 0.10.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-path 0.10.22 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-utils 0.3.1 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-validate 0.10.1 (registry+https://github.com/rust-lang/crates.io-index)",
 + "gix-path",
 + "gix-utils",
 + "gix-validate",
   "itoa",
   "smallvec",
-  "thiserror 2.0.12",
-@@ -4394,17 +4374,18 @@ dependencies = [
+  "thiserror 2.0.17",
+@@ -4659,18 +4668,19 @@ dependencies = [
+ 
  [[package]]
  name = "gix-object"
- version = "0.50.1"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.52.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.53.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "aff2047f96d57bcc721426e11ec0f9efeb432d5e6ef5f1aa84cfc55198971dca"
++checksum = "7ec9557a30ab9abfec4d67975413e3099509ed5da599c901ea40f7da52755128"
  dependencies = [
   "bstr",
-- "gix-actor 0.35.3",
-- "gix-date 0.10.4",
-+ "gix-actor",
-+ "gix-date",
-  "gix-features 0.43.1",
-  "gix-hash 0.19.0",
-  "gix-hashtable 0.9.0",
-- "gix-path 0.10.20",
-- "gix-utils 0.3.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-validate 0.10.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-actor 0.36.0",
+- "gix-date 0.11.0",
+- "gix-features 0.44.1",
+- "gix-hash 0.20.1",
+- "gix-hashtable 0.10.0",
+- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-utils 0.3.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-validate 0.10.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-actor 0.36.1",
++ "gix-date 0.11.1",
++ "gix-features 0.45.0",
++ "gix-hash 0.21.0",
++ "gix-hashtable 0.11.0",
 + "gix-path",
 + "gix-utils",
 + "gix-validate",
   "itoa",
   "serde",
   "smallvec",
-@@ -4415,18 +4396,19 @@ dependencies = [
+@@ -4680,19 +4690,20 @@ dependencies = [
+ 
  [[package]]
  name = "gix-odb"
- version = "0.70.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.72.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.73.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "9c9d7af10fda9df0bb4f7f9bd507963560b3c66cb15a5b825caf752e0eb109ac"
++checksum = "6a7eb6f7017bf94ce8cf00da03a8a32d4199fcbee6940c5bba213ca98d01d78f"
  dependencies = [
   "arc-swap",
-- "gix-date 0.10.4",
-+ "gix-date",
-  "gix-features 0.43.1",
-  "gix-fs 0.16.0",
-  "gix-hash 0.19.0",
-  "gix-hashtable 0.9.0",
-  "gix-object 0.50.1",
+- "gix-date 0.11.0",
+- "gix-features 0.44.1",
+- "gix-fs 0.17.0",
+- "gix-hash 0.20.1",
+- "gix-hashtable 0.10.0",
+- "gix-object 0.52.0",
++ "gix-date 0.11.1",
++ "gix-features 0.45.0",
++ "gix-fs 0.18.0",
++ "gix-hash 0.21.0",
++ "gix-hashtable 0.11.0",
++ "gix-object 0.53.0",
   "gix-pack",
-- "gix-path 0.10.20",
-- "gix-quote 0.6.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-quote 0.6.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 + "gix-path",
 + "gix-quote",
   "parking_lot",
   "serde",
   "tempfile",
-@@ -4436,15 +4418,16 @@ dependencies = [
+@@ -4701,17 +4712,18 @@ dependencies = [
+ 
  [[package]]
  name = "gix-pack"
- version = "0.60.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.62.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.63.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "d8571df89bfca5abb49c3e3372393f7af7e6f8b8dbe2b96303593cef5b263019"
++checksum = "bb0811847c93e98e1694ae0f519fb52af62da1cebeaf0a764840e392c6e41b38"
  dependencies = [
   "clru",
-- "gix-chunk 0.4.11 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-chunk 0.4.12 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-features 0.44.1",
+- "gix-hash 0.20.1",
+- "gix-hashtable 0.10.0",
+- "gix-object 0.52.0",
+- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-tempfile 19.0.1",
 + "gix-chunk",
-  "gix-features 0.43.1",
-  "gix-hash 0.19.0",
-  "gix-hashtable 0.9.0",
-  "gix-object 0.50.1",
-- "gix-path 0.10.20",
++ "gix-features 0.45.0",
++ "gix-hash 0.21.0",
++ "gix-hashtable 0.11.0",
++ "gix-object 0.53.0",
 + "gix-path",
-  "gix-tempfile 18.0.0",
++ "gix-tempfile 20.0.0",
   "memmap2",
   "parking_lot",
-@@ -4457,47 +4440,36 @@ dependencies = [
+  "serde",
+@@ -4723,11 +4735,12 @@ dependencies = [
  [[package]]
  name = "gix-packetline"
- version = "0.19.1"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+ version = "0.20.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "2592fbd36249a2fea11056f7055cc376301ef38d903d157de41998335bbf1f93"
++checksum = "fad0ffb982a289888087a165d3e849cbac724f2aa5431236b050dd2cb9c7de31"
  dependencies = [
   "bstr",
   "faster-hex",
-- "gix-trace 0.1.13 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-trace 0.1.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 + "gix-trace",
-  "thiserror 2.0.12",
+  "thiserror 2.0.17",
  ]
  
- [[package]]
- name = "gix-packetline-blocking"
- version = "0.19.1"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
--dependencies = [
-- "bstr",
-- "faster-hex",
-- "gix-trace 0.1.13 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "thiserror 2.0.12",
+@@ -4738,68 +4751,60 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "7cb06c3e4f8eed6e24fd915fa93145e28a511f4ea0e768bae16673e05ed3f366"
+ dependencies = [
+  "bstr",
+- "gix-trace 0.1.15 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-validate 0.10.1 (registry+https://github.com/rust-lang/crates.io-index)",
+- "thiserror 2.0.17",
 -]
 -
 -[[package]]
 -name = "gix-path"
--version = "0.10.19"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "c6279d323d925ad4790602105ae27df4b915e7a7d81e4cdba2603121c03ad111"
-+checksum = "fc4e706f328cd494cc8f932172e123a72b9a4711b0db5e411681432a89bd4c94"
- dependencies = [
-  "bstr",
-- "gix-trace 0.1.13 (registry+https://github.com/rust-lang/crates.io-index)",
-- "gix-validate 0.10.0 (registry+https://github.com/rust-lang/crates.io-index)",
-- "home",
-- "once_cell",
-+ "faster-hex",
+-version = "0.10.22"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
+-dependencies = [
+- "bstr",
+- "gix-trace 0.1.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-validate 0.10.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 + "gix-trace",
-  "thiserror 2.0.12",
++ "gix-validate",
+  "thiserror 2.0.17",
  ]
  
- [[package]]
- name = "gix-path"
- version = "0.10.20"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "06d37034a4c67bbdda76f7bcd037b2f7bc0fba0c09a6662b19697a5716e7b2fd"
- dependencies = [
-  "bstr",
-- "gix-trace 0.1.13 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-validate 0.10.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+ "gix-trace",
-+ "gix-validate",
-  "home",
-  "once_cell",
-  "thiserror 2.0.12",
-@@ -4506,21 +4478,23 @@ dependencies = [
  [[package]]
  name = "gix-pathspec"
- version = "0.12.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.13.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.14.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "daedead611c9bd1f3640dc90a9012b45f790201788af4d659f28d94071da7fba"
++checksum = "ed9e0c881933c37a7ef45288d6c5779c4a7b3ad240b4c37657e1d9829eb90085"
  dependencies = [
-  "bitflags 2.9.1",
+  "bitflags 2.10.0",
   "bstr",
-  "gix-attributes 0.27.0",
+- "gix-attributes 0.28.1",
++ "gix-attributes 0.29.0",
   "gix-config-value",
-  "gix-glob 0.21.0",
-- "gix-path 0.10.20",
+- "gix-glob 0.22.1",
+- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-glob 0.23.0",
 + "gix-path",
-  "thiserror 2.0.12",
+  "thiserror 2.0.17",
  ]
  
  [[package]]
  name = "gix-prompt"
- version = "0.11.1"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.11.2"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.12.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "6ffa1a7a34c81710aaa666a428c142b6c5d640492fcd41267db0740d923c7906"
++checksum = "974b142ea650fb0050a301958f49c8cc68929c36f686e9606a381ce39da34fd9"
  dependencies = [
   "gix-command",
   "gix-config-value",
-@@ -4532,11 +4506,12 @@ dependencies = [
+  "parking_lot",
+- "rustix 1.1.2",
++ "rustix",
+  "thiserror 2.0.17",
+ ]
+ 
  [[package]]
  name = "gix-protocol"
- version = "0.51.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.53.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.54.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "12b4b807c47ffcf7c1e5b8119585368a56449f3493da93b931e1d4239364e922"
++checksum = "21348ce0b01fb5e3850e9014733d5ddf6bfeebb100967246572e6b02a29a4fef"
  dependencies = [
   "bstr",
   "gix-credentials",
-- "gix-date 0.10.4",
-+ "gix-date",
-  "gix-features 0.43.1",
-  "gix-hash 0.19.0",
-  "gix-lock 18.0.0",
-@@ -4546,9 +4521,9 @@ dependencies = [
+- "gix-date 0.11.0",
+- "gix-features 0.44.1",
+- "gix-hash 0.20.1",
+- "gix-lock 19.0.0",
++ "gix-date 0.11.1",
++ "gix-features 0.45.0",
++ "gix-hash 0.21.0",
++ "gix-lock 20.0.0",
+  "gix-negotiate",
+- "gix-object 0.52.0",
+- "gix-ref 0.55.0",
++ "gix-object 0.53.0",
++ "gix-ref 0.56.0",
   "gix-refspec",
-  "gix-revwalk 0.21.0",
+- "gix-revwalk 0.23.0",
++ "gix-revwalk 0.24.0",
   "gix-shallow",
-- "gix-trace 0.1.13 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-trace 0.1.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 + "gix-trace",
   "gix-transport",
-- "gix-utils 0.3.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-utils 0.3.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 + "gix-utils",
   "maybe-async",
   "serde",
-  "thiserror 2.0.12",
-@@ -4562,17 +4537,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "4a375a75b4d663e8bafe3bf4940a18a23755644c13582fa326e99f8f987d83fd"
+  "thiserror 2.0.17",
+@@ -4813,17 +4818,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "e912ec04b7b1566a85ad486db0cab6b9955e3e32bcd3c3a734542ab3af084c5b"
  dependencies = [
   "bstr",
-- "gix-utils 0.3.0 (registry+https://github.com/rust-lang/crates.io-index)",
-- "thiserror 2.0.12",
+- "gix-utils 0.3.1 (registry+https://github.com/rust-lang/crates.io-index)",
+- "thiserror 2.0.17",
 -]
 -
 -[[package]]
 -name = "gix-quote"
--version = "0.6.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.6.1"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
 -dependencies = [
 - "bstr",
-- "gix-utils 0.3.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-utils 0.3.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 + "gix-utils",
-  "thiserror 2.0.12",
+  "thiserror 2.0.17",
  ]
  
-@@ -4582,16 +4547,16 @@ version = "0.52.1"
- source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "d1b7985657029684d759f656b09abc3e2c73085596d5cdb494428823970a7762"
- dependencies = [
-- "gix-actor 0.35.2",
-+ "gix-actor",
-  "gix-features 0.42.1",
-  "gix-fs 0.15.0",
+@@ -4839,10 +4834,10 @@ dependencies = [
   "gix-hash 0.18.0",
   "gix-lock 17.1.0",
   "gix-object 0.49.1",
-- "gix-path 0.10.19",
+- "gix-path 0.10.22 (registry+https://github.com/rust-lang/crates.io-index)",
 + "gix-path",
   "gix-tempfile 17.1.0",
-- "gix-utils 0.3.0 (registry+https://github.com/rust-lang/crates.io-index)",
-- "gix-validate 0.10.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-utils 0.3.1 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-validate 0.10.1 (registry+https://github.com/rust-lang/crates.io-index)",
 + "gix-utils",
 + "gix-validate",
   "memmap2",
-  "thiserror 2.0.12",
-  "winnow 0.7.12",
-@@ -4600,18 +4565,19 @@ dependencies = [
+  "thiserror 2.0.17",
+  "winnow 0.7.14",
+@@ -4850,19 +4845,20 @@ dependencies = [
+ 
  [[package]]
  name = "gix-ref"
- version = "0.53.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.55.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
+-dependencies = [
+- "gix-actor 0.36.0",
+- "gix-features 0.44.1",
+- "gix-fs 0.17.0",
+- "gix-hash 0.20.1",
+- "gix-lock 19.0.0",
+- "gix-object 0.52.0",
+- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-tempfile 19.0.1",
+- "gix-utils 0.3.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-validate 0.10.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++version = "0.56.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "4b7a23209d4e4cbdc2086d294f5f3f8707ac6286768847024d952d8cd3278c5b"
- dependencies = [
-- "gix-actor 0.35.3",
-+ "gix-actor",
-  "gix-features 0.43.1",
-  "gix-fs 0.16.0",
-  "gix-hash 0.19.0",
-  "gix-lock 18.0.0",
-  "gix-object 0.50.1",
-- "gix-path 0.10.20",
++checksum = "16f21c66e188cb95207d30c9b2d21b0d234f570dbb97d8fd493081b6990dcb9d"
++dependencies = [
++ "gix-actor 0.36.1",
++ "gix-features 0.45.0",
++ "gix-fs 0.18.0",
++ "gix-hash 0.21.0",
++ "gix-lock 20.0.0",
++ "gix-object 0.53.0",
 + "gix-path",
-  "gix-tempfile 18.0.0",
-- "gix-utils 0.3.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-validate 0.10.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-tempfile 20.0.0",
 + "gix-utils",
 + "gix-validate",
   "memmap2",
   "serde",
-  "thiserror 2.0.12",
-@@ -4621,12 +4587,13 @@ dependencies = [
+  "thiserror 2.0.17",
+@@ -4871,32 +4867,34 @@ dependencies = [
+ 
  [[package]]
  name = "gix-refspec"
- version = "0.31.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.33.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.34.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "7d29cae1ae31108826e7156a5e60bffacab405f4413f5bc0375e19772cce0055"
++checksum = "853157fd71394f7f382af2e28a7cd78c5c7bd28b7c5d7de7272e1ec97a869159"
  dependencies = [
   "bstr",
-  "gix-hash 0.19.0",
+- "gix-glob 0.22.1",
+- "gix-hash 0.20.1",
++ "gix-glob 0.23.0",
++ "gix-hash 0.21.0",
   "gix-revision",
-- "gix-validate 0.10.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-validate 0.10.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 + "gix-validate",
   "smallvec",
-  "thiserror 2.0.12",
+  "thiserror 2.0.17",
  ]
-@@ -4634,17 +4601,18 @@ dependencies = [
+ 
  [[package]]
  name = "gix-revision"
- version = "0.35.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.37.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.38.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "f651f2b1742f760bb8161d6743229206e962b73d9c33c41f4e4aefa6586cbd3d"
++checksum = "63c1956637d13fe273178f425c04b0458ea678c150cb8ed325957a63cb1136f6"
  dependencies = [
-  "bitflags 2.9.1",
+  "bitflags 2.10.0",
   "bstr",
-  "gix-commitgraph 0.29.0",
-- "gix-date 0.10.4",
-+ "gix-date",
-  "gix-hash 0.19.0",
-  "gix-hashtable 0.9.0",
-  "gix-object 0.50.1",
-  "gix-revwalk 0.21.0",
-- "gix-trace 0.1.13 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-commitgraph 0.30.1",
+- "gix-date 0.11.0",
+- "gix-hash 0.20.1",
+- "gix-hashtable 0.10.0",
+- "gix-object 0.52.0",
+- "gix-revwalk 0.23.0",
+- "gix-trace 0.1.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-commitgraph 0.31.0",
++ "gix-date 0.11.1",
++ "gix-hash 0.21.0",
++ "gix-hashtable 0.11.0",
++ "gix-object 0.53.0",
++ "gix-revwalk 0.24.0",
 + "gix-trace",
   "serde",
-  "thiserror 2.0.12",
+  "thiserror 2.0.17",
  ]
-@@ -4656,7 +4624,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "1bc756b73225bf005ddeb871d1ca7b3c33e2417d0d53e56effa5a36765b52b28"
- dependencies = [
-  "gix-commitgraph 0.28.0",
-- "gix-date 0.10.3",
-+ "gix-date",
-  "gix-hash 0.18.0",
-  "gix-hashtable 0.8.1",
-  "gix-object 0.49.1",
-@@ -4667,10 +4635,11 @@ dependencies = [
+@@ -4918,14 +4916,15 @@ dependencies = [
+ 
  [[package]]
  name = "gix-revwalk"
- version = "0.21.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.23.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.24.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "06e74f91709729e099af6721bd0fa7d62f243f2005085152301ca5cdd86ec02c"
- dependencies = [
-  "gix-commitgraph 0.29.0",
-- "gix-date 0.10.4",
-+ "gix-date",
-  "gix-hash 0.19.0",
-  "gix-hashtable 0.9.0",
-  "gix-object 0.50.1",
-@@ -4685,7 +4654,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "276d6ce81e71c18e6c9c3de2c5015e85a7495d1bf33e0a7587e997b8bd040715"
+ dependencies = [
+- "gix-commitgraph 0.30.1",
+- "gix-date 0.11.0",
+- "gix-hash 0.20.1",
+- "gix-hashtable 0.10.0",
+- "gix-object 0.52.0",
++ "gix-commitgraph 0.31.0",
++ "gix-date 0.11.1",
++ "gix-hash 0.21.0",
++ "gix-hashtable 0.11.0",
++ "gix-object 0.53.0",
+  "smallvec",
+  "thiserror 2.0.17",
+ ]
+@@ -4937,7 +4936,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "d0dabbc78c759ecc006b970339394951b2c8e1e38a37b072c105b80b84c308fd"
  dependencies = [
-  "bitflags 2.9.1",
-- "gix-path 0.10.19",
+  "bitflags 2.10.0",
+- "gix-path 0.10.22 (registry+https://github.com/rust-lang/crates.io-index)",
 + "gix-path",
   "libc",
   "windows-sys 0.59.0",
  ]
-@@ -4693,19 +4662,21 @@ dependencies = [
+@@ -4945,10 +4944,11 @@ dependencies = [
  [[package]]
  name = "gix-sec"
- version = "0.12.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+ version = "0.12.2"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "09f7053ed7c66633b56c57bc6ed3377be3166eaf3dc2df9f1c5ec446df6fdf2c"
++checksum = "ea9962ed6d9114f7f100efe038752f41283c225bb507a2888903ac593dffa6be"
  dependencies = [
-  "bitflags 2.9.1",
-- "gix-path 0.10.20",
+  "bitflags 2.10.0",
+- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 + "gix-path",
   "libc",
   "serde",
-- "windows-sys 0.60.2",
-+ "windows-sys 0.59.0",
- ]
+  "windows-sys 0.61.2",
+@@ -4956,46 +4956,49 @@ dependencies = [
  
  [[package]]
  name = "gix-shallow"
- version = "0.5.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "d936745103243ae4c510f19e0760ce73fb0f08096588fdbe0f0d7fb7ce8944b7"
+-version = "0.6.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.7.0"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "9c1c467fb9f7ec1d33613c2ea5482de514bcb84b8222a793cdc4c71955832356"
  dependencies = [
   "bstr",
-  "gix-hash 0.19.0",
-@@ -4717,7 +4688,8 @@ dependencies = [
+- "gix-hash 0.20.1",
+- "gix-lock 19.0.0",
++ "gix-hash 0.21.0",
++ "gix-lock 20.0.0",
+  "serde",
+  "thiserror 2.0.17",
+ ]
+ 
  [[package]]
  name = "gix-status"
- version = "0.20.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.22.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.23.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "2a4afff9b34eeececa8bdc32b42fb318434b6b1391d9f8d45fe455af08dc2d35"
++checksum = "1084eb17030ddbda1705c94ff6f79678dd7f15762deda74edf0f38e33711079c"
  dependencies = [
   "bstr",
   "filetime",
-@@ -4729,7 +4701,7 @@ dependencies = [
-  "gix-hash 0.19.0",
-  "gix-index 0.41.0",
-  "gix-object 0.50.1",
-- "gix-path 0.10.20",
+  "gix-diff",
+  "gix-dir",
+- "gix-features 0.44.1",
++ "gix-features 0.45.0",
+  "gix-filter",
+- "gix-fs 0.17.0",
+- "gix-hash 0.20.1",
+- "gix-index 0.43.0",
+- "gix-object 0.52.0",
+- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-fs 0.18.0",
++ "gix-hash 0.21.0",
++ "gix-index 0.44.0",
++ "gix-object 0.53.0",
 + "gix-path",
   "gix-pathspec",
-  "gix-worktree 0.42.0",
+- "gix-worktree 0.44.0",
++ "gix-worktree 0.45.0",
   "portable-atomic",
-@@ -4739,11 +4711,12 @@ dependencies = [
+  "thiserror 2.0.17",
+ ]
+ 
  [[package]]
  name = "gix-submodule"
- version = "0.20.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.22.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.23.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "657cc5dd43cbc7a14d9c5aaf02cfbe9c2a15d077cded3f304adb30ef78852d3e"
++checksum = "fe0b0d02a3c5968a2d86de2a56ab28c3b50aa28d8324d49383b7bd71d26e6d84"
  dependencies = [
   "bstr",
   "gix-config",
-- "gix-path 0.10.20",
+- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 + "gix-path",
   "gix-pathspec",
   "gix-refspec",
   "gix-url",
-@@ -4768,7 +4741,8 @@ dependencies = [
+@@ -5019,11 +5022,12 @@ dependencies = [
+ 
  [[package]]
  name = "gix-tempfile"
- version = "18.0.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "19.0.1"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "20.0.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "666c0041bcdedf5fa05e9bef663c897debab24b7dc1741605742412d1d47da57"
++checksum = "816bbb99bbf8cd329e38342594528506f224c4937a6341dbd1d16ee4082f621c"
  dependencies = [
   "dashmap",
-  "gix-fs 0.16.0",
-@@ -4807,11 +4781,6 @@ name = "gix-trace"
- version = "0.1.13"
+- "gix-fs 0.17.0",
++ "gix-fs 0.18.0",
+  "libc",
+  "parking_lot",
+  "tempfile",
+@@ -5055,33 +5059,29 @@ dependencies = [
+ 
+ [[package]]
+ name = "gix-trace"
+-version = "0.1.15"
++version = "0.1.16"
  source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "e2ccaf54b0b1743a695b482ca0ab9d7603744d8d10b2e5d1a332fef337bee658"
+-checksum = "1d3f59a8de2934f6391b6b3a1a7654eae18961fcb9f9c843533fed34ad0f3457"
 -
 -[[package]]
 -name = "gix-trace"
--version = "0.1.13"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.1.15"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++checksum = "edd971cd6961fb1ebb29a0052a4ab04d8498dbf363c122e137b04753a3bbb5c3"
  dependencies = [
   "tracing-core",
  ]
-@@ -4819,7 +4788,8 @@ dependencies = [
+ 
  [[package]]
  name = "gix-transport"
- version = "0.48.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.50.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.51.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "12f7cc0179fc89d53c54e1f9ce51229494864ab4bf136132d69db1b011741ca3"
++checksum = "03c5445af84383b949856a36accfde9f90bdfc10bb1f640f105917f9d5419509"
  dependencies = [
   "base64 0.22.1",
   "bstr",
-@@ -4828,7 +4798,7 @@ dependencies = [
+  "gix-command",
   "gix-credentials",
-  "gix-features 0.43.1",
+- "gix-features 0.44.1",
++ "gix-features 0.45.0",
   "gix-packetline",
-- "gix-quote 0.6.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-quote 0.6.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 + "gix-quote",
-  "gix-sec 0.12.0",
+  "gix-sec 0.12.2",
   "gix-url",
+- "reqwest 0.12.24",
++ "reqwest 0.12.27",
   "serde",
-@@ -4843,7 +4813,7 @@ checksum = "b8648172f85aca3d6e919c06504b7ac26baef54e04c55eb0100fa588c102cc33"
- dependencies = [
-  "bitflags 2.9.1",
-  "gix-commitgraph 0.28.0",
-- "gix-date 0.10.3",
-+ "gix-date",
-  "gix-hash 0.18.0",
-  "gix-hashtable 0.8.1",
-  "gix-object 0.49.1",
-@@ -4855,11 +4825,12 @@ dependencies = [
+  "thiserror 2.0.17",
+ ]
+@@ -5105,28 +5105,30 @@ dependencies = [
+ 
  [[package]]
  name = "gix-traverse"
- version = "0.47.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.49.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.50.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "c7cdc82509d792ba0ad815f86f6b469c7afe10f94362e96c4494525a6601bdd5"
- dependencies = [
-  "bitflags 2.9.1",
-  "gix-commitgraph 0.29.0",
-- "gix-date 0.10.4",
-+ "gix-date",
-  "gix-hash 0.19.0",
-  "gix-hashtable 0.9.0",
-  "gix-object 0.50.1",
-@@ -4871,11 +4842,12 @@ dependencies = [
++checksum = "c1f7582730a236aba16b4c9a5e9ac64bcbe7f155a38ae5938320de96760beb23"
+ dependencies = [
+  "bitflags 2.10.0",
+- "gix-commitgraph 0.30.1",
+- "gix-date 0.11.0",
+- "gix-hash 0.20.1",
+- "gix-hashtable 0.10.0",
+- "gix-object 0.52.0",
+- "gix-revwalk 0.23.0",
++ "gix-commitgraph 0.31.0",
++ "gix-date 0.11.1",
++ "gix-hash 0.21.0",
++ "gix-hashtable 0.11.0",
++ "gix-object 0.53.0",
++ "gix-revwalk 0.24.0",
+  "smallvec",
+  "thiserror 2.0.17",
+ ]
+ 
  [[package]]
  name = "gix-url"
- version = "0.32.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.33.2"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.34.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "1b76a9d266254ad287ffd44467cd88e7868799b08f4d52e02d942b93e514d16f"
++checksum = "cff1996dfb9430b3699d89224c674169c1ae355eacc52bf30a03c0b8bffe73d9"
  dependencies = [
   "bstr",
-  "gix-features 0.43.1",
-- "gix-path 0.10.20",
+- "gix-features 0.44.1",
+- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-features 0.45.0",
 + "gix-path",
   "percent-encoding",
   "serde",
-  "thiserror 2.0.12",
-@@ -4887,15 +4859,6 @@ name = "gix-utils"
- version = "0.3.0"
+  "thiserror 2.0.17",
+@@ -5137,15 +5139,6 @@ name = "gix-utils"
+ version = "0.3.1"
  source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "5351af2b172caf41a3728eb4455326d84e0d70fe26fc4de74ab0bd37df4191c5"
+ checksum = "befcdbdfb1238d2854591f760a48711bed85e72d80a10e8f2f93f656746ef7c5"
 -dependencies = [
 - "fastrand",
 - "unicode-normalization",
@@ -2042,52 +1753,64 @@ index 60b520f8d..8406c39d0 100644
 -
 -[[package]]
 -name = "gix-utils"
--version = "0.3.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.3.1"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
  dependencies = [
   "bstr",
   "fastrand",
-@@ -4912,15 +4875,6 @@ dependencies = [
-  "thiserror 2.0.12",
+@@ -5162,15 +5155,6 @@ dependencies = [
+  "thiserror 2.0.17",
  ]
  
 -[[package]]
 -name = "gix-validate"
--version = "0.10.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.10.1"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
 -dependencies = [
 - "bstr",
-- "thiserror 2.0.12",
+- "thiserror 2.0.17",
 -]
 -
  [[package]]
  name = "gix-worktree"
  version = "0.41.0"
-@@ -4936,14 +4890,15 @@ dependencies = [
+@@ -5186,42 +5170,44 @@ dependencies = [
   "gix-ignore 0.15.0",
   "gix-index 0.40.1",
   "gix-object 0.49.1",
-- "gix-path 0.10.19",
-- "gix-validate 0.10.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-path 0.10.22 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-validate 0.10.1 (registry+https://github.com/rust-lang/crates.io-index)",
 + "gix-path",
 + "gix-validate",
  ]
  
  [[package]]
  name = "gix-worktree"
- version = "0.42.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.44.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.45.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "55f625ac9126c19bef06dbc6d2703cdd7987e21e35b497bb265ac37d383877b1"
++checksum = "e0ac49293df83b81da60ad8313f0376a5a7d6b11739ea7e97c0e1ba17b63d2a6"
  dependencies = [
   "bstr",
-  "gix-attributes 0.27.0",
-@@ -4954,15 +4909,16 @@ dependencies = [
-  "gix-ignore 0.16.0",
-  "gix-index 0.41.0",
-  "gix-object 0.50.1",
-- "gix-path 0.10.20",
-- "gix-validate 0.10.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-attributes 0.28.1",
+- "gix-features 0.44.1",
+- "gix-fs 0.17.0",
+- "gix-glob 0.22.1",
+- "gix-hash 0.20.1",
+- "gix-ignore 0.17.1",
+- "gix-index 0.43.0",
+- "gix-object 0.52.0",
+- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-validate 0.10.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-attributes 0.29.0",
++ "gix-features 0.45.0",
++ "gix-fs 0.18.0",
++ "gix-glob 0.23.0",
++ "gix-hash 0.21.0",
++ "gix-ignore 0.18.0",
++ "gix-index 0.44.0",
++ "gix-object 0.53.0",
 + "gix-path",
 + "gix-validate",
   "serde",
@@ -2095,2198 +1818,1438 @@ index 60b520f8d..8406c39d0 100644
  
  [[package]]
  name = "gix-worktree-state"
- version = "0.20.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#202bc6da79854d1fb6bb32b9c6bb2a6f882c77f5"
+-version = "0.22.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
++version = "0.23.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "06ba9b17cbacc02b25801197b20100f7f9bd621db1e7fce9d3c8ab3175207bf8"
++checksum = "35c6ca09a99ff8d95b4ab4085a94547f89e39164ef23989f9df07257a353f7ef"
  dependencies = [
   "bstr",
-  "gix-features 0.43.1",
-@@ -4972,7 +4928,7 @@ dependencies = [
-  "gix-hash 0.19.0",
-  "gix-index 0.41.0",
-  "gix-object 0.50.1",
-- "gix-path 0.10.20",
+- "gix-features 0.44.1",
++ "gix-features 0.45.0",
+  "gix-filter",
+- "gix-fs 0.17.0",
+- "gix-index 0.43.0",
+- "gix-object 0.52.0",
+- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-worktree 0.44.0",
++ "gix-fs 0.18.0",
++ "gix-index 0.44.0",
++ "gix-object 0.53.0",
 + "gix-path",
-  "gix-worktree 0.42.0",
++ "gix-worktree 0.45.0",
   "io-close",
-  "thiserror 2.0.12",
-@@ -5012,7 +4968,7 @@ dependencies = [
-  "proc-macro-error",
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
- 
- [[package]]
-@@ -5091,14 +5047,14 @@ dependencies = [
-  "proc-macro-error",
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
+  "thiserror 2.0.17",
  ]
+@@ -5705,9 +5691,9 @@ dependencies = [
  
  [[package]]
- name = "h2"
--version = "0.3.26"
-+version = "0.3.27"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "81fe527a889e1532da5c525686d96d4c2e74cdd345badf8dfef9f6b39dd5f5e8"
-+checksum = "0beca50380b1fc32983fc1cb4587bfa4bb9e78fc259aad4a0032d2080309222d"
- dependencies = [
-  "bytes",
-  "fnv",
-@@ -5106,7 +5062,7 @@ dependencies = [
-  "futures-sink",
-  "futures-util",
-  "http 0.2.12",
-- "indexmap 2.9.0",
-+ "indexmap 2.10.0",
-  "slab",
-  "tokio",
-  "tokio-util",
-@@ -5115,9 +5071,9 @@ dependencies = [
- 
- [[package]]
- name = "h2"
--version = "0.4.10"
-+version = "0.4.12"
+ name = "hyper-util"
+-version = "0.1.18"
++version = "0.1.19"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "a9421a676d1b147b16b82c9225157dc629087ef8ec4d5e2960f9437a90dac0a5"
-+checksum = "f3c0b69cfcb4e1b9f1bf2f53f95f766e4661169728ec61cd3fe5a0166f2d1386"
+-checksum = "52e9a2a24dc5c6821e71a7030e1e14b7b632acac55c40e9d2e082c621261bb56"
++checksum = "727805d60e7938b76b826a6ef209eb70eaa1812794f9424d4a4e2d740662df5f"
  dependencies = [
-  "atomic-waker",
+  "base64 0.22.1",
   "bytes",
-@@ -5125,7 +5081,7 @@ dependencies = [
-  "futures-core",
-  "futures-sink",
-  "http 1.3.1",
-- "indexmap 2.9.0",
-+ "indexmap 2.10.0",
-  "slab",
-  "tokio",
-  "tokio-util",
-@@ -5208,9 +5164,9 @@ checksum = "2304e00983f87ffb38b55b444b5e3b60a884b5d30c0fca7d82fe33449bbe55ea"
- 
- [[package]]
- name = "hermit-abi"
--version = "0.4.0"
-+version = "0.5.2"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "fbf6a919d6cf397374f7dfeeea91d974c7c0a7221d0d0f4f20d859d329e53fcc"
-+checksum = "fc0fef456e4baa96da950455cd02c081ca953b141298e41db3fc7e36b1da849c"
- 
- [[package]]
- name = "hex"
-@@ -5341,14 +5297,14 @@ dependencies = [
-  "futures-channel",
-  "futures-core",
-  "futures-util",
-- "h2 0.3.26",
-+ "h2 0.3.27",
-  "http 0.2.12",
-  "http-body 0.4.6",
-  "httparse",
-  "httpdate",
-  "itoa",
-  "pin-project-lite",
-- "socket2 0.5.9",
-+ "socket2 0.5.10",
+@@ -5726,7 +5712,7 @@ dependencies = [
   "tokio",
   "tower-service",
   "tracing",
-@@ -5364,7 +5320,7 @@ dependencies = [
-  "bytes",
-  "futures-channel",
-  "futures-util",
-- "h2 0.4.10",
-+ "h2 0.4.12",
-  "http 1.3.1",
-  "http-body 1.0.1",
-  "httparse",
-@@ -5392,21 +5348,20 @@ dependencies = [
- 
- [[package]]
- name = "hyper-rustls"
--version = "0.27.5"
-+version = "0.27.7"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "2d191583f3da1305256f22463b9bb0471acad48a4e534a5218b9963e9c1f59b2"
-+checksum = "e3c93eb611681b207e1fe55d5a71ecf91572ec8a6705cdb6857f7d8d5242cf58"
- dependencies = [
-- "futures-util",
-  "http 1.3.1",
-  "hyper 1.6.0",
-  "hyper-util",
-- "rustls 0.23.27",
-+ "rustls 0.23.31",
-  "rustls-native-certs",
-  "rustls-pki-types",
-  "tokio",
-  "tokio-rustls 0.26.2",
-  "tower-service",
-- "webpki-roots 0.26.11",
-+ "webpki-roots 1.0.2",
+- "windows-registry",
++ "windows-registry 0.6.1",
  ]
  
  [[package]]
-@@ -5440,9 +5395,9 @@ dependencies = [
- 
- [[package]]
- name = "hyper-util"
--version = "0.1.13"
-+version = "0.1.16"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "b1c293b6b3d21eca78250dc7dbebd6b9210ec5530e038cbfe0661b5c47ab06e8"
-+checksum = "8d9b05277c7e8da2c93a568989bb6207bef0112e8d17df7a6eda4a3cf143bc5e"
- dependencies = [
-  "base64 0.22.1",
-  "bytes",
-@@ -5456,7 +5411,7 @@ dependencies = [
-  "libc",
-  "percent-encoding",
-  "pin-project-lite",
-- "socket2 0.5.9",
-+ "socket2 0.6.0",
-  "system-configuration 0.6.1",
-  "tokio",
-  "tower-service",
-@@ -5547,9 +5502,9 @@ checksum = "00210d6893afc98edb752b664b8890f0ef174c8adbb8d0be9710fa66fbbf72d3"
+@@ -5811,9 +5797,9 @@ checksum = "7aedcccd01fc5fe81e6b489c15b247b8b0690feb23304303a9e560f37efc560a"
  
  [[package]]
  name = "icu_properties"
--version = "2.0.0"
-+version = "2.0.1"
+-version = "2.1.1"
++version = "2.1.2"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "2549ca8c7241c82f59c80ba2a6f415d931c5b58d24fb8412caa1a1f02c49139a"
-+checksum = "016c619c1eeb94efb86809b015c58f479963de65bdb6253345c1a1276f22e32b"
+-checksum = "e93fcd3157766c0c8da2f8cff6ce651a31f0810eaa1c51ec363ef790bbb5fb99"
++checksum = "020bfc02fe870ec3a66d93e677ccca0562506e5872c650f893269e08615d74ec"
  dependencies = [
-  "displaydoc",
   "icu_collections",
-@@ -5563,9 +5518,9 @@ dependencies = [
+  "icu_locale_core",
+@@ -5825,9 +5811,9 @@ dependencies = [
  
  [[package]]
  name = "icu_properties_data"
--version = "2.0.0"
-+version = "2.0.1"
+-version = "2.1.1"
++version = "2.1.2"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "8197e866e47b68f8f7d95249e172903bec06004b18b2937f1095d40a0c57de04"
-+checksum = "298459143998310acd25ffe6810ed544932242d3f07083eee1084d83a71bd632"
+-checksum = "02845b3647bb045f1100ecd6480ff52f34c35f82d9880e029d329c21d1054899"
++checksum = "616c294cf8d725c6afcd8f55abc17c56464ef6211f9ed59cccffe534129c77af"
  
  [[package]]
  name = "icu_provider"
-@@ -5646,9 +5601,9 @@ dependencies = [
+@@ -5974,14 +5960,15 @@ dependencies = [
  
  [[package]]
- name = "indexmap"
--version = "2.9.0"
-+version = "2.10.0"
+ name = "insta"
+-version = "1.44.3"
++version = "1.45.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "cea70ddb795996207ad57735b50c5982d8844f38ba9ee5f1aedcfb708a2aa11e"
-+checksum = "fe4cd85333e22411419a0bcae1297d25e58c9443848b11dc6a86fefe8c78a661"
+-checksum = "b5c943d4415edd8153251b6f197de5eb1640e56d84e8d9159bea190421c73698"
++checksum = "b76866be74d68b1595eb8060cb9191dca9c021db2316558e52ddc5d55d41b66c"
  dependencies = [
-  "equivalent",
-  "hashbrown 0.15.4",
-@@ -5843,7 +5798,7 @@ checksum = "03343451ff899767262ec32146f6d559dd759fdadf42ff0e227c7c48f72594b4"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
+  "console",
+  "once_cell",
+  "serde",
+  "similar",
++ "tempfile",
  ]
  
  [[package]]
-@@ -5895,9 +5850,9 @@ dependencies = [
+@@ -6061,9 +6048,9 @@ dependencies = [
  
  [[package]]
- name = "jpeg-decoder"
--version = "0.3.1"
-+version = "0.3.2"
+ name = "itoa"
+-version = "1.0.15"
++version = "1.0.16"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "f5d4a7da358eff58addd2877a45865158f0d78c911d43a5784ceb7bbf52833b0"
-+checksum = "00810f1d8b74be64b13dbf3db89ac67740615d6c891f0e7b6179326533011a07"
+-checksum = "4a5f13b858c8d314ee3e8f639011f7ccefe71f97f96e50151fb991f267928e2c"
++checksum = "7ee5b5339afb4c41626dde77b7a611bd4f2c202b897852b4bcf5d03eddc61010"
  
  [[package]]
- name = "js-sys"
-@@ -5954,7 +5909,7 @@ dependencies = [
-  "log",
-  "secret-service",
-  "security-framework 2.11.1",
-- "security-framework 3.2.0",
-+ "security-framework 3.3.0",
-  "windows-sys 0.60.2",
-  "zeroize",
- ]
-@@ -5997,7 +5952,7 @@ checksum = "02cb977175687f33fa4afa0c95c112b987ea1443e5a51c8f8ff27dc618270cc2"
- dependencies = [
-  "cssparser",
-  "html5ever",
-- "indexmap 2.9.0",
-+ "indexmap 2.10.0",
-  "selectors",
- ]
+ name = "javascriptcore-rs"
+@@ -6116,9 +6103,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "jiff-tzdb"
+-version = "0.1.4"
++version = "0.1.5"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "c1283705eb0a21404d2bfd6eef2a7593d240bc42a0bdb39db0ad6fa2ec026524"
++checksum = "68971ebff725b9e2ca27a601c5eb38a4c5d64422c4cbab0c535f248087eda5c2"
+ 
+ [[package]]
+ name = "jiff-tzdb-platform"
+@@ -6163,9 +6150,9 @@ dependencies = [
  
-@@ -6027,7 +5982,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "6e9ec52138abedcc58dc17a7c6c0c00a2bdb4f3427c7f63fa97fd0d859155caf"
+ [[package]]
+ name = "js-sys"
+-version = "0.3.82"
++version = "0.3.83"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "b011eec8cc36da2aab2d5cff675ec18454fad408585853910a202391cf9f8e65"
++checksum = "464a3709c7f55f1f721e5389aa6ea4e3bc6aba669353300af094b29ffbdde1d8"
  dependencies = [
-  "gtk-sys",
-- "libloading",
-+ "libloading 0.7.4",
   "once_cell",
- ]
+  "wasm-bindgen",
+@@ -6316,24 +6303,24 @@ checksum = "2c4a545a15244c7d945065b5d392b2d2d7f21526fba56ce51467b06ed445e8f7"
  
-@@ -6048,9 +6003,9 @@ dependencies = [
+ [[package]]
+ name = "libc"
+-version = "0.2.177"
++version = "0.2.178"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "2874a2af47a2325c2001a6e6fad9b16a53b802102b528163885171cf92b15976"
++checksum = "37c93d8daa9d8a012fd8ab92f088405fb202ea0b6ab73ee2482ae66af4f42091"
  
  [[package]]
- name = "libgit2-sys"
--version = "0.18.1+1.9.0"
-+version = "0.18.2+1.9.1"
+ name = "libdbus-sys"
+-version = "0.2.6"
++version = "0.2.7"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "e1dcb20f84ffcdd825c7a311ae347cce604a6f084a767dec4a4929829645290e"
-+checksum = "1c42fe03df2bd3c53a3a9c7317ad91d80c81cd1fb0caec8d7cc4cd2bfa10c222"
+-checksum = "5cbe856efeb50e4681f010e9aaa2bf0a644e10139e54cde10fc83a307c23bd9f"
++checksum = "328c4789d42200f1eeec05bd86c9c13c7f091d2ba9a6ea35acdf51f31bc0f043"
  dependencies = [
-  "cc",
-  "libc",
-@@ -6070,11 +6025,21 @@ dependencies = [
-  "winapi",
+  "pkg-config",
  ]
  
-+[[package]]
-+name = "libloading"
-+version = "0.8.8"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "07033963ba89ebaf1584d767badaa2e8fcec21aedea6b8c0346d487d49c28667"
-+dependencies = [
-+ "cfg-if",
-+ "windows-targets 0.53.3",
-+]
-+
  [[package]]
- name = "libredox"
--version = "0.1.3"
-+version = "0.1.9"
+ name = "libgit2-sys"
+-version = "0.18.2+1.9.1"
++version = "0.18.3+1.9.2"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "c0ff37bd590ca25063e35af745c343cb7a0271906fb7b37e4813e8f79f00268d"
-+checksum = "391290121bad3d37fbddad76d8f5d1c1c314cfc646d143d7e07a3086ddff0ce3"
+-checksum = "1c42fe03df2bd3c53a3a9c7317ad91d80c81cd1fb0caec8d7cc4cd2bfa10c222"
++checksum = "c9b3acc4b91781bb0b3386669d325163746af5f6e4f73e6d2d630e09a35f3487"
  dependencies = [
-  "bitflags 2.9.1",
+  "cc",
   "libc",
-@@ -6108,9 +6073,9 @@ dependencies = [
+@@ -6365,13 +6352,13 @@ dependencies = [
  
  [[package]]
- name = "libz-rs-sys"
--version = "0.5.0"
-+version = "0.5.1"
+ name = "libredox"
+-version = "0.1.10"
++version = "0.1.11"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "6489ca9bd760fe9642d7644e827b0c9add07df89857b0416ee15c1cc1a3b8c5a"
-+checksum = "172a788537a2221661b480fee8dc5f96c580eb34fa88764d3205dc356c7e4221"
+-checksum = "416f7e718bdb06000964960ffa43b4335ad4012ae8b99060261aa4a8088d5ccb"
++checksum = "df15f6eac291ed1cf25865b1ee60399f57e7c227e7f51bdbd4c5270396a9ed50"
  dependencies = [
-  "zlib-rs",
+  "bitflags 2.10.0",
+  "libc",
+- "redox_syscall",
++ "redox_syscall 0.6.0",
  ]
-@@ -6157,9 +6122,9 @@ checksum = "241eaef5fd12c88705a01fc1066c48c4b36e0dd4377dcdc7ec3942cea7a69956"
- 
- [[package]]
- name = "litrs"
--version = "0.4.1"
-+version = "0.4.2"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "b4ce301924b7887e9d637144fdade93f9dfff9b60981d4ac161db09720d39aa5"
-+checksum = "f5e54036fe321fd421e10d732f155734c4e4afd610dd556d9a82833ab3ee0bed"
  
  [[package]]
- name = "lock_api"
-@@ -6244,7 +6209,7 @@ checksum = "88a9689d8d44bf9964484516275f5cd4c9b59457a6940c1d5d0ecbb94510a36b"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
+@@ -6399,15 +6386,6 @@ dependencies = [
+  "vcpkg",
  ]
  
+-[[package]]
+-name = "libz-rs-sys"
+-version = "0.5.2"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "840db8cf39d9ec4dd794376f38acc40d0fc65eec2a8f484f7fd375b84602becd"
+-dependencies = [
+- "zlib-rs",
+-]
+-
  [[package]]
-@@ -6282,7 +6247,7 @@ checksum = "5cf92c10c7e361d6b99666ec1c6f9805b0bea2c3bd8c78dc6fe98ac5bd78db11"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
+ name = "libz-sys"
+ version = "1.1.23"
+@@ -6430,12 +6408,6 @@ dependencies = [
+  "libc",
  ]
  
+-[[package]]
+-name = "linux-raw-sys"
+-version = "0.4.15"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "d26c52dbd32dccf2d10cac7725f8eae5296885fb5703b261f7d0a0739ec807ab"
+-
  [[package]]
-@@ -6293,9 +6258,9 @@ checksum = "ae960838283323069879657ca3de837e9f7bbb4c7bf6ea7f1b290d5e9476d2e0"
+ name = "linux-raw-sys"
+ version = "0.11.0"
+@@ -6465,11 +6437,11 @@ dependencies = [
  
  [[package]]
- name = "memchr"
--version = "2.7.4"
-+version = "2.7.5"
+ name = "log"
+-version = "0.4.28"
++version = "0.4.29"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "78ca9ab1a0babb1e7d5695e3530886289c18cf2f87ec19a575a0abdce112e3a3"
-+checksum = "32a282da65faaf38286cf3be983213fcf1d2e2a58700e808f83f4ea9a4804bc0"
+-checksum = "34080505efa8e45a4b816c349525ebe327ceaa8559756f0356cba97ef3bf7432"
++checksum = "5e5032e24019045c762d3c0f28f5b6b8bbf38563a65908389bf7978758920897"
+ dependencies = [
+- "serde",
++ "serde_core",
+  "value-bag",
+ ]
  
- [[package]]
- name = "memmap2"
-@@ -6317,12 +6282,12 @@ dependencies = [
+@@ -6492,8 +6464,8 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "65fd3f75411f4725061682ed91f131946e912859d0044d39c4ec0aac818d7621"
+ dependencies = [
+  "cc",
+- "objc2 0.6.3",
+- "objc2-foundation 0.3.2",
++ "objc2",
++ "objc2-foundation",
+  "time",
+ ]
  
- [[package]]
- name = "migrations_internals"
--version = "2.2.0"
-+version = "2.2.1"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "fd01039851e82f8799046eabbb354056283fb265c8ec0996af940f4e85a380ff"
-+checksum = "3bda1634d70d5bd53553cf15dca9842a396e8c799982a3ad22998dc44d961f24"
+@@ -6600,7 +6572,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "36c791ecdf977c99f45f23280405d7723727470f6689a5e6dbf513ac547ae10d"
  dependencies = [
   "serde",
-- "toml",
-+ "toml 0.9.5",
+- "toml 0.9.8",
++ "toml 0.9.10+spec-1.1.0",
  ]
  
  [[package]]
-@@ -6360,15 +6325,15 @@ checksum = "68354c5c6bd36d73ff3feceb05efa59b6acb7626617f4962be322a825e61f79a"
+@@ -6681,9 +6653,9 @@ dependencies = [
  
  [[package]]
- name = "minisign-verify"
--version = "0.2.3"
-+version = "0.2.4"
+ name = "mio"
+-version = "1.1.0"
++version = "1.1.1"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "6367d84fb54d4242af283086402907277715b8fe46976963af5ebf173f8efba3"
-+checksum = "e856fdd13623a2f5f2f54676a4ee49502a96a80ef4a62bcedd23d52427c44d43"
+-checksum = "69d83b0086dc8ecf3ce9ae2874b2d1290252e2a30720bea58a5c6639b0092873"
++checksum = "a69bcab0ad47271a0234d9422b131806bf3968021e5dc9328caf2d4cd58557fc"
+ dependencies = [
+  "libc",
+  "log",
+@@ -6699,9 +6671,9 @@ checksum = "dce6dd36094cac388f119d2e9dc82dc730ef91c32a6222170d630e5414b956e6"
  
  [[package]]
- name = "miniz_oxide"
--version = "0.8.8"
-+version = "0.8.9"
+ name = "moxcms"
+-version = "0.7.10"
++version = "0.7.11"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "3be647b768db090acb35d5ec5db2b0e1f1de11133ca123b9eacf5137868f892a"
-+checksum = "1fa76a2c86f704bdb222d66965fb3d63269ce38518b83cb0575fca855ebb6316"
+-checksum = "80986bbbcf925ebd3be54c26613d861255284584501595cf418320c078945608"
++checksum = "ac9557c559cd6fc9867e122e20d2cbefc9ca29d80d027a8e39310920ed2f0a97"
  dependencies = [
-  "adler2",
-  "simd-adler32",
-@@ -6376,14 +6341,14 @@ dependencies = [
+  "num-traits",
+  "pxfm",
+@@ -6717,10 +6689,10 @@ dependencies = [
+  "dpi",
+  "gtk",
+  "keyboard-types",
+- "objc2 0.6.3",
++ "objc2",
+  "objc2-app-kit",
+  "objc2-core-foundation",
+- "objc2-foundation 0.3.2",
++ "objc2-foundation",
+  "once_cell",
+  "png 0.17.16",
+  "serde",
+@@ -6853,7 +6825,7 @@ dependencies = [
+  "kqueue",
+  "libc",
+  "log",
+- "mio 1.1.0",
++ "mio 1.1.1",
+  "notify-types",
+  "walkdir",
+  "windows-sys 0.60.2",
+@@ -6881,9 +6853,9 @@ checksum = "5e0826a989adedc2a244799e823aece04662b66609d96af8dff7ac6df9a8925d"
  
  [[package]]
- name = "mio"
--version = "1.0.3"
-+version = "1.0.4"
+ name = "ntapi"
+-version = "0.4.1"
++version = "0.4.2"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "2886843bf800fba2e3377cff24abf6379b4c4d5c6681eaf9ea5b0d15090450bd"
-+checksum = "78bed444cc8a2160f01cbcf811ef18cac863ad68ae8ca62092e8db51d51c761c"
+-checksum = "e8a3895c6391c39d7fe7ebc444a87eb2991b2a0bc718fdabd071eec617fc68e4"
++checksum = "c70f219e21142367c70c0b30c6a9e3a14d55b4d12a204d897fbec83a0363f081"
+ dependencies = [
+  "winapi",
+ ]
+@@ -7016,22 +6988,6 @@ dependencies = [
+  "malloc_buf",
+ ]
+ 
+-[[package]]
+-name = "objc-sys"
+-version = "0.3.5"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "cdb91bdd390c7ce1a8607f35f3ca7151b65afc0ff5ff3b34fa350f7d7c7e4310"
+-
+-[[package]]
+-name = "objc2"
+-version = "0.5.2"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "46a785d4eeff09c14c487497c162e92766fbb3e4059a71840cecc03d9a50b804"
+-dependencies = [
+- "objc-sys",
+- "objc2-encode",
+-]
+-
+ [[package]]
+ name = "objc2"
+ version = "0.6.3"
+@@ -7049,9 +7005,9 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "d49e936b501e5c5bf01fda3a9452ff86dc3ea98ad5f283e1455153142d97518c"
  dependencies = [
+  "bitflags 2.10.0",
+- "block2 0.6.2",
++ "block2",
   "libc",
-  "log",
-- "wasi 0.11.0+wasi-snapshot-preview1",
-- "windows-sys 0.52.0",
-+ "wasi 0.11.1+wasi-snapshot-preview1",
-+ "windows-sys 0.59.0",
+- "objc2 0.6.3",
++ "objc2",
+  "objc2-cloud-kit",
+  "objc2-core-data",
+  "objc2-core-foundation",
+@@ -7059,8 +7015,8 @@ dependencies = [
+  "objc2-core-image",
+  "objc2-core-text",
+  "objc2-core-video",
+- "objc2-foundation 0.3.2",
+- "objc2-quartz-core 0.3.2",
++ "objc2-foundation",
++ "objc2-quartz-core",
  ]
  
  [[package]]
-@@ -6394,23 +6359,23 @@ checksum = "4e1d4c44418358edcac6e1d9ce59cea7fb38052429c7704033f1196f0c179e6a"
+@@ -7070,8 +7026,8 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "73ad74d880bb43877038da939b7427bba67e9dd42004a18b809ba7d87cee241c"
+ dependencies = [
+  "bitflags 2.10.0",
+- "objc2 0.6.3",
+- "objc2-foundation 0.3.2",
++ "objc2",
++ "objc2-foundation",
+ ]
  
  [[package]]
- name = "muda"
--version = "0.17.0"
-+version = "0.17.1"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "58b89bf91c19bf036347f1ab85a81c560f08c0667c8601bece664d860a600988"
-+checksum = "01c1738382f66ed56b3b9c8119e794a2e23148ac8ea214eda86622d4cb9d415a"
+@@ -7081,8 +7037,8 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "0b402a653efbb5e82ce4df10683b6b28027616a2715e90009947d50b8dd298fa"
  dependencies = [
-  "crossbeam-channel",
-  "dpi",
-  "gtk",
-  "keyboard-types",
-  "objc2 0.6.1",
-- "objc2-app-kit 0.3.1",
-+ "objc2-app-kit",
-  "objc2-core-foundation",
-  "objc2-foundation 0.3.1",
-  "once_cell",
-  "png",
-  "serde",
-  "thiserror 2.0.12",
-- "windows-sys 0.59.0",
-+ "windows-sys 0.60.2",
+  "bitflags 2.10.0",
+- "objc2 0.6.3",
+- "objc2-foundation 0.3.2",
++ "objc2",
++ "objc2-foundation",
  ]
  
  [[package]]
-@@ -6661,23 +6626,24 @@ dependencies = [
+@@ -7093,7 +7049,7 @@ checksum = "2a180dd8642fa45cdb7dd721cd4c11b1cadd4929ce112ebd8b9f5803cc79d536"
+ dependencies = [
+  "bitflags 2.10.0",
+  "dispatch2",
+- "objc2 0.6.3",
++ "objc2",
+ ]
  
  [[package]]
- name = "num_enum"
--version = "0.7.3"
-+version = "0.7.4"
+@@ -7104,7 +7060,7 @@ checksum = "e022c9d066895efa1345f8e33e584b9f958da2fd4cd116792e15e07e4720a807"
+ dependencies = [
+  "bitflags 2.10.0",
+  "dispatch2",
+- "objc2 0.6.3",
++ "objc2",
+  "objc2-core-foundation",
+  "objc2-io-surface",
+ ]
+@@ -7115,8 +7071,8 @@ version = "0.3.2"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "4e613fc340b2220f734a8595782c551f1250e969d87d3be1ae0579e8d4065179"
-+checksum = "a973b4e44ce6cad84ce69d797acf9a044532e4184c4f267913d1b546a0727b7a"
+ checksum = "e5d563b38d2b97209f8e861173de434bd0214cf020e3423a52624cd1d989f006"
  dependencies = [
-  "num_enum_derive",
-+ "rustversion",
+- "objc2 0.6.3",
+- "objc2-foundation 0.3.2",
++ "objc2",
++ "objc2-foundation",
  ]
  
  [[package]]
- name = "num_enum_derive"
--version = "0.7.3"
-+version = "0.7.4"
+@@ -7125,8 +7081,8 @@ version = "0.3.2"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "af1844ef2428cc3e1cb900be36181049ef3d3193c63e43026cfe202983b27a56"
-+checksum = "77e878c846a8abae00dd069496dbe8751b16ac1c3d6bd2a7283a938e8228f90d"
+ checksum = "ca347214e24bc973fc025fd0d36ebb179ff30536ed1f80252706db19ee452009"
  dependencies = [
-  "proc-macro-crate 3.3.0",
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
+- "objc2 0.6.3",
+- "objc2-foundation 0.3.2",
++ "objc2",
++ "objc2-foundation",
  ]
  
  [[package]]
-@@ -6724,22 +6690,6 @@ dependencies = [
-  "objc2-exception-helper",
+@@ -7136,7 +7092,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "0cde0dfb48d25d2b4862161a4d5fcc0e3c24367869ad306b0c9ec0073bfed92d"
+ dependencies = [
+  "bitflags 2.10.0",
+- "objc2 0.6.3",
++ "objc2",
+  "objc2-core-foundation",
+  "objc2-core-graphics",
+ ]
+@@ -7148,7 +7104,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "d425caf1df73233f29fd8a5c3e5edbc30d2d4307870f802d18f00d83dc5141a6"
+ dependencies = [
+  "bitflags 2.10.0",
+- "objc2 0.6.3",
++ "objc2",
+  "objc2-core-foundation",
+  "objc2-core-graphics",
+  "objc2-io-surface",
+@@ -7169,18 +7125,6 @@ dependencies = [
+  "cc",
  ]
  
 -[[package]]
--name = "objc2-app-kit"
+-name = "objc2-foundation"
 -version = "0.2.2"
 -source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "e4e89ad9e3d7d297152b17d39ed92cd50ca8063a89a9fa569046d41568891eff"
+-checksum = "0ee638a5da3799329310ad4cfa62fbf045d5f56e3ef5ba4149e7452dcf89d5a8"
 -dependencies = [
-- "bitflags 2.9.1",
+- "bitflags 2.10.0",
 - "block2 0.5.1",
 - "libc",
 - "objc2 0.5.2",
-- "objc2-core-data 0.2.2",
-- "objc2-core-image 0.2.2",
-- "objc2-foundation 0.2.2",
-- "objc2-quartz-core 0.2.2",
 -]
 -
  [[package]]
- name = "objc2-app-kit"
- version = "0.3.1"
-@@ -6751,10 +6701,10 @@ dependencies = [
+ name = "objc2-foundation"
+ version = "0.3.2"
+@@ -7188,9 +7132,9 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "e3e0adef53c21f888deb4fa59fc59f7eb17404926ee8a6f59f5df0fd7f9f3272"
+ dependencies = [
+  "bitflags 2.10.0",
+- "block2 0.6.2",
++ "block2",
   "libc",
-  "objc2 0.6.1",
-  "objc2-cloud-kit",
-- "objc2-core-data 0.3.1",
-+ "objc2-core-data",
+- "objc2 0.6.3",
++ "objc2",
   "objc2-core-foundation",
-  "objc2-core-graphics",
-- "objc2-core-image 0.3.1",
-+ "objc2-core-image",
-  "objc2-foundation 0.3.1",
-  "objc2-quartz-core 0.3.1",
  ]
-@@ -6770,18 +6720,6 @@ dependencies = [
-  "objc2-foundation 0.3.1",
+ 
+@@ -7211,7 +7155,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "180788110936d59bab6bd83b6060ffdfffb3b922ba1396b312ae795e1de9d81d"
+ dependencies = [
+  "bitflags 2.10.0",
+- "objc2 0.6.3",
++ "objc2",
+  "objc2-core-foundation",
+ ]
+ 
+@@ -7221,22 +7165,10 @@ version = "0.3.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "2a1e6550c4caed348956ce3370c9ffeca70bb1dbed4fa96112e7c6170e074586"
+ dependencies = [
+- "objc2 0.6.3",
++ "objc2",
+  "objc2-core-foundation",
  ]
  
 -[[package]]
--name = "objc2-core-data"
+-name = "objc2-metal"
 -version = "0.2.2"
 -source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "617fbf49e071c178c0b24c080767db52958f716d9eabdf0890523aeae54773ef"
+-checksum = "dd0cba1276f6023976a406a14ffa85e1fdd19df6b0f737b063b95f6c8c7aadd6"
 -dependencies = [
-- "bitflags 2.9.1",
+- "bitflags 2.10.0",
 - "block2 0.5.1",
 - "objc2 0.5.2",
 - "objc2-foundation 0.2.2",
 -]
 -
  [[package]]
- name = "objc2-core-data"
- version = "0.3.1"
-@@ -6817,18 +6755,6 @@ dependencies = [
-  "objc2-io-surface",
- ]
- 
+ name = "objc2-osa-kit"
+ version = "0.3.2"
+@@ -7244,22 +7176,9 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "f112d1746737b0da274ef79a23aac283376f335f4095a083a267a082f21db0c0"
+ dependencies = [
+  "bitflags 2.10.0",
+- "objc2 0.6.3",
++ "objc2",
+  "objc2-app-kit",
+- "objc2-foundation 0.3.2",
+-]
+-
 -[[package]]
--name = "objc2-core-image"
+-name = "objc2-quartz-core"
 -version = "0.2.2"
 -source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "55260963a527c99f1819c4f8e3b47fe04f9650694ef348ffd2227e8196d34c80"
+-checksum = "e42bee7bff906b14b167da2bac5efe6b6a07e6f7c0a21a7308d40c960242dc7a"
 -dependencies = [
+- "bitflags 2.10.0",
 - "block2 0.5.1",
 - "objc2 0.5.2",
 - "objc2-foundation 0.2.2",
 - "objc2-metal",
--]
--
- [[package]]
- name = "objc2-core-image"
- version = "0.3.1"
-@@ -6862,7 +6788,6 @@ checksum = "0ee638a5da3799329310ad4cfa62fbf045d5f56e3ef5ba4149e7452dcf89d5a8"
- dependencies = [
-  "bitflags 2.9.1",
-  "block2 0.5.1",
-- "dispatch",
-  "libc",
-  "objc2 0.5.2",
++ "objc2-foundation",
  ]
-@@ -6921,7 +6846,7 @@ checksum = "26bb88504b5a050dbba515d2414607bf5e57dd56b107bc5f0351197a3e7bdc5d"
+ 
+ [[package]]
+@@ -7269,9 +7188,9 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "96c1358452b371bf9f104e21ec536d37a650eb10f7ee379fff67d2e08d537f1f"
  dependencies = [
-  "bitflags 2.9.1",
-  "objc2 0.6.1",
-- "objc2-app-kit 0.3.1",
-+ "objc2-app-kit",
-  "objc2-foundation 0.3.1",
+  "bitflags 2.10.0",
+- "objc2 0.6.3",
++ "objc2",
+  "objc2-core-foundation",
+- "objc2-foundation 0.3.2",
++ "objc2-foundation",
  ]
  
-@@ -6970,7 +6895,7 @@ dependencies = [
-  "bitflags 2.9.1",
-  "block2 0.6.1",
-  "objc2 0.6.1",
-- "objc2-app-kit 0.3.1",
-+ "objc2-app-kit",
+ [[package]]
+@@ -7281,7 +7200,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "709fe137109bd1e8b5a99390f77a7d8b2961dafc1a1c5db8f2e60329ad6d895a"
+ dependencies = [
+  "bitflags 2.10.0",
+- "objc2 0.6.3",
++ "objc2",
   "objc2-core-foundation",
-  "objc2-foundation 0.3.1",
  ]
-@@ -6990,6 +6915,12 @@ version = "1.21.3"
- source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "42f5e15c9953c5e4ccceeb2e7382a716482c34515315f7b03532b8b4e8393d2d"
- 
-+[[package]]
-+name = "once_cell_polyfill"
-+version = "1.70.1"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "a4895175b425cb1f87721b59f0f286c2092bd4af812243672510e1ac53e2e0ad"
-+
- [[package]]
- name = "open"
- version = "5.3.2"
-@@ -7004,9 +6935,9 @@ dependencies = [
  
- [[package]]
- name = "openssl"
--version = "0.10.72"
-+version = "0.10.73"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "fedfea7d58a1f73118430a55da6a286e7b044961736ce96a16a17068ea25e5da"
-+checksum = "8505734d46c8ab1e19a1dce3aef597ad87dcb4c37e7188231769bd6bd51cebf8"
- dependencies = [
-  "bitflags 2.9.1",
-  "cfg-if",
-@@ -7025,7 +6956,7 @@ checksum = "a948666b637a0f465e8564c73e89d4dde00d72d4d473cc972f390fc3dcee7d9c"
+@@ -7292,8 +7211,8 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "d87d638e33c06f577498cbcc50491496a3ed4246998a7fbba7ccb98b1e7eab22"
  dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
+  "bitflags 2.10.0",
+- "block2 0.6.2",
+- "objc2 0.6.3",
++ "block2",
++ "objc2",
+  "objc2-cloud-kit",
+  "objc2-core-data",
+  "objc2-core-foundation",
+@@ -7301,8 +7220,8 @@ dependencies = [
+  "objc2-core-image",
+  "objc2-core-location",
+  "objc2-core-text",
+- "objc2-foundation 0.3.2",
+- "objc2-quartz-core 0.3.2",
++ "objc2-foundation",
++ "objc2-quartz-core",
+  "objc2-user-notifications",
  ]
  
- [[package]]
-@@ -7036,18 +6967,18 @@ checksum = "d05e27ee213611ffe7d6348b942e8f942b37114c00cc03cec254295a4a17852e"
- 
- [[package]]
- name = "openssl-src"
--version = "300.5.0+3.5.0"
-+version = "300.5.1+3.5.1"
+@@ -7312,8 +7231,8 @@ version = "0.3.2"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "e8ce546f549326b0e6052b649198487d91320875da901e7bd11a06d1ee3f9c2f"
-+checksum = "735230c832b28c000e3bc117119e6466a663ec73506bc0a9907ea4187508e42a"
+ checksum = "9df9128cbbfef73cda168416ccf7f837b62737d748333bfe9ab71c245d76613e"
  dependencies = [
-  "cc",
+- "objc2 0.6.3",
+- "objc2-foundation 0.3.2",
++ "objc2",
++ "objc2-foundation",
  ]
  
  [[package]]
- name = "openssl-sys"
--version = "0.9.108"
-+version = "0.9.109"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "e145e1651e858e820e4860f7b9c5e169bc1d8ce1c86043be79fa7b7634821847"
-+checksum = "90096e2e47630d78b7d1c20952dc621f957103f8bc2c8359ec81290d75238571"
+@@ -7323,11 +7242,11 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "b2e5aaab980c433cf470df9d7af96a7b46a9d892d521a2cbbb2f8a4c16751e7f"
  dependencies = [
-  "cc",
-  "libc",
-@@ -7074,20 +7005,21 @@ dependencies = [
+  "bitflags 2.10.0",
+- "block2 0.6.2",
+- "objc2 0.6.3",
++ "block2",
++ "objc2",
+  "objc2-app-kit",
+  "objc2-core-foundation",
+- "objc2-foundation 0.3.2",
++ "objc2-foundation",
+  "objc2-javascript-core",
+  "objc2-security",
+ ]
+@@ -7357,7 +7276,7 @@ dependencies = [
+  "mime",
+  "parse_link_header",
+  "percent-encoding",
+- "reqwest 0.12.24",
++ "reqwest 0.12.27",
+  "schemars 0.8.22",
+  "serde",
+  "serde_json",
+@@ -7451,15 +7370,15 @@ dependencies = [
  
  [[package]]
  name = "os_info"
--version = "3.11.0"
-+version = "3.12.0"
+-version = "3.13.0"
++version = "3.14.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "41fc863e2ca13dc2d5c34fb22ea4a588248ac14db929616ba65c45f21744b1e9"
-+checksum = "d0e1ac5fde8d43c34139135df8ea9ee9465394b2d8d20f032d38998f64afffc3"
+-checksum = "7c39b5918402d564846d5aba164c09a66cc88d232179dfd3e3c619a25a268392"
++checksum = "e4022a17595a00d6a369236fdae483f0de7f0a339960a53118b818238e132224"
  dependencies = [
+  "android_system_properties",
   "log",
-+ "plist",
-  "serde",
-  "windows-sys 0.52.0",
- ]
- 
- [[package]]
- name = "os_pipe"
--version = "1.2.1"
-+version = "1.2.2"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "5ffd2b0a5634335b135d5728d84c5e0fd726954b87111f7506a61c502280d982"
-+checksum = "db335f4760b14ead6290116f2427bf33a14d4f0617d49f78a246de10c1831224"
- dependencies = [
-  "libc",
-  "windows-sys 0.59.0",
-@@ -7202,7 +7134,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "b4c5cc86750666a3ed20bdaf5ca2a0344f9c67674cae0515bec2da16fbaa47db"
- dependencies = [
-  "fixedbitset 0.4.2",
-- "indexmap 2.9.0",
-+ "indexmap 2.10.0",
- ]
- 
- [[package]]
-@@ -7213,7 +7145,7 @@ checksum = "54acf3a685220b533e437e264e4d932cfbdc4cc7ec0cd232ed73c08d03b8a7ca"
- dependencies = [
-  "fixedbitset 0.5.7",
-  "hashbrown 0.15.4",
-- "indexmap 2.9.0",
-+ "indexmap 2.10.0",
+  "nix 0.30.1",
+- "objc2 0.6.3",
+- "objc2-foundation 0.3.2",
++ "objc2",
++ "objc2-foundation",
+  "objc2-ui-kit",
   "serde",
- ]
- 
-@@ -7321,7 +7253,7 @@ dependencies = [
-  "phf_shared 0.11.3",
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
- 
- [[package]]
-@@ -7368,7 +7300,7 @@ checksum = "6e918e4ff8c4549eb882f14b3a4bc8c8bc93de829416eacf579f1207a8fbf861"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
- 
- [[package]]
-@@ -7402,13 +7334,13 @@ checksum = "7edddbd0b52d732b21ad9a5fab5c704c14cd949e5e9a1ec5929a24fded1b904c"
- 
- [[package]]
- name = "plist"
--version = "1.7.1"
-+version = "1.7.4"
+  "windows-sys 0.61.2",
+@@ -7481,8 +7400,8 @@ version = "0.3.1"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "eac26e981c03a6e53e0aee43c113e3202f5581d5360dae7bd2c70e800dd0451d"
-+checksum = "3af6b589e163c5a788fab00ce0c0366f6efbb9959c2f9874b224936af7fce7e1"
+ checksum = "732c71caeaa72c065bb69d7ea08717bd3f4863a4f451402fc9513e29dbd5261b"
  dependencies = [
-  "base64 0.22.1",
-- "indexmap 2.9.0",
-- "quick-xml 0.32.0",
-+ "indexmap 2.10.0",
-+ "quick-xml 0.38.1",
+- "objc2 0.6.3",
+- "objc2-foundation 0.3.2",
++ "objc2",
++ "objc2-foundation",
+  "objc2-osa-kit",
   "serde",
-  "time",
- ]
-@@ -7428,24 +7360,23 @@ dependencies = [
- 
- [[package]]
- name = "polling"
--version = "3.7.4"
-+version = "3.10.0"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "a604568c3202727d1507653cb121dbd627a58684eb09a820fd746bee38b4442f"
-+checksum = "b5bd19146350fe804f7cb2669c851c03d69da628803dab0d98018142aaa5d829"
+  "serde_json",
+@@ -7538,7 +7457,7 @@ checksum = "2621685985a2ebf1c516881c026032ac7deafcda1a2c9b7850dc81e3dfcb64c1"
  dependencies = [
   "cfg-if",
+  "libc",
+- "redox_syscall",
++ "redox_syscall 0.5.18",
+  "smallvec",
+  "windows-link 0.2.1",
+ ]
+@@ -7826,15 +7745,15 @@ dependencies = [
   "concurrent-queue",
   "hermit-abi",
   "pin-project-lite",
-- "rustix 0.38.44",
-- "tracing",
-- "windows-sys 0.59.0",
-+ "rustix 1.0.8",
-+ "windows-sys 0.60.2",
+- "rustix 1.1.2",
++ "rustix",
+  "windows-sys 0.61.2",
  ]
  
  [[package]]
  name = "portable-atomic"
--version = "1.11.0"
-+version = "1.11.1"
+-version = "1.11.1"
++version = "1.12.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "350e9b48cbc6b0e028b0473b114454c6316e57336ee184ceab6e53f72c178b3e"
-+checksum = "f84267b20a16ea918e43c6a88433c2d54fa145c92a811b5b047ccbe153674483"
+-checksum = "f84267b20a16ea918e43c6a88433c2d54fa145c92a811b5b047ccbe153674483"
++checksum = "f59e70c4aef1e55797c2e8fd94a4f2a973fc972cfde0e0b05f683667b0cd39dd"
  
  [[package]]
  name = "portable-atomic-util"
-@@ -7563,7 +7494,7 @@ version = "3.3.0"
+@@ -7926,7 +7845,7 @@ version = "3.4.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "edce586971a4dfaa28950c6f18ed55e0406c1ab88bbce2c6f6293a7aaba73d35"
+ checksum = "219cb19e96be00ab2e37d6e299658a0cfa83e52429179969b0f0121b4ac46983"
  dependencies = [
-- "toml_edit 0.22.26",
-+ "toml_edit 0.22.27",
- ]
- 
- [[package]]
-@@ -7644,7 +7575,7 @@ dependencies = [
-  "itertools",
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
+- "toml_edit 0.23.7",
++ "toml_edit 0.23.10+spec-1.0.0",
  ]
  
  [[package]]
-@@ -7694,18 +7625,18 @@ dependencies = [
- 
- [[package]]
- name = "quick-xml"
--version = "0.32.0"
-+version = "0.37.5"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "1d3a6e5838b60e0e8fa7a43f22ade549a37d61f8bdbe636d0d7816191de969c2"
-+checksum = "331e97a1af0bf59823e6eadffe373d7b27f485be8748f71471c662c1f269b7fb"
- dependencies = [
-  "memchr",
- ]
+@@ -8090,9 +8009,9 @@ dependencies = [
  
  [[package]]
- name = "quick-xml"
--version = "0.37.5"
-+version = "0.38.1"
+ name = "pxfm"
+-version = "0.1.26"
++version = "0.1.27"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "331e97a1af0bf59823e6eadffe373d7b27f485be8748f71471c662c1f269b7fb"
-+checksum = "9845d9dccf565065824e69f9f235fafba1587031eda353c1f1561cd6a6be78f4"
+-checksum = "b3502d6155304a4173a5f2c34b52b7ed0dd085890326cb50fd625fdf39e86b3b"
++checksum = "7186d3822593aa4393561d186d1393b3923e9d6163d3fbfd6e825e3e6cf3e6a8"
  dependencies = [
-  "memchr",
+  "num-traits",
  ]
-@@ -7722,8 +7653,8 @@ dependencies = [
-  "quinn-proto",
-  "quinn-udp",
-  "rustc-hash",
-- "rustls 0.23.27",
-- "socket2 0.5.9",
-+ "rustls 0.23.31",
-+ "socket2 0.5.10",
-  "thiserror 2.0.12",
-  "tokio",
-  "tracing",
-@@ -7742,7 +7673,7 @@ dependencies = [
-  "rand 0.9.2",
-  "ring",
-  "rustc-hash",
-- "rustls 0.23.27",
-+ "rustls 0.23.31",
-  "rustls-pki-types",
-  "slab",
-  "thiserror 2.0.12",
-@@ -7753,14 +7684,14 @@ dependencies = [
- 
- [[package]]
- name = "quinn-udp"
--version = "0.5.12"
-+version = "0.5.13"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "ee4e529991f949c5e25755532370b8af5d114acae52326361d68d47af64aa842"
-+checksum = "fcebb1209ee276352ef14ff8732e24cc2b02bbac986cd74a4c81bcb2f9881970"
- dependencies = [
-  "cfg_aliases",
-  "libc",
-  "once_cell",
-- "socket2 0.5.9",
-+ "socket2 0.5.10",
-  "tracing",
-  "windows-sys 0.59.0",
+@@ -8322,6 +8241,15 @@ dependencies = [
+  "bitflags 2.10.0",
  ]
-@@ -7776,9 +7707,9 @@ dependencies = [
- 
- [[package]]
- name = "r-efi"
--version = "5.2.0"
-+version = "5.3.0"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "74765f6d916ee2faa39bc8e68e4f3ed8949b48cccdac59983d287a7cb71ce9c5"
-+checksum = "69cdb34c158ceb288df11e18b4bd39de994f6657d83847bdffdbd7f346754b0f"
- 
- [[package]]
- name = "radium"
-@@ -7904,9 +7835,9 @@ checksum = "20675572f6f24e9e76ef639bc5552774ed45f1c30e2951e1e99c59888861c539"
  
++[[package]]
++name = "redox_syscall"
++version = "0.6.0"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "ec96166dafa0886eb81fe1c0a388bece180fbef2135f97c1e2cf8302e74b43b5"
++dependencies = [
++ "bitflags 2.10.0",
++]
++
  [[package]]
- name = "redox_syscall"
--version = "0.5.12"
-+version = "0.5.17"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "928fca9cf2aa042393a8325b9ead81d2f0df4cb12e1e24cef072922ccd99c5af"
-+checksum = "5407465600fb0548f1442edf71dd20683c6ed326200ace4b1ef0763521bb3b77"
- dependencies = [
-  "bitflags 2.9.1",
- ]
-@@ -7924,9 +7855,9 @@ dependencies = [
+ name = "redox_users"
+ version = "0.4.6"
+@@ -8451,14 +8379,14 @@ dependencies = [
  
  [[package]]
- name = "redox_users"
--version = "0.5.0"
-+version = "0.5.2"
+ name = "reqwest"
+-version = "0.12.24"
++version = "0.12.27"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "dd6f9d3d47bdd2ad6945c5015a226ec6155d0bcdfd8f7cd29f86b71f8de99d2b"
-+checksum = "a4e608c6638b9c18977b00b475ac1f28d14e84b27d8d42f70e0bf1e3dec127ac"
+-checksum = "9d0946410b9f7b082a427e4ef5c8ff541a88b357bc6c637c40db3a68ac70a36f"
++checksum = "8e893f6bece5953520ddbb3f8f46f3ef36dd1fef4ee9b087c4b4a725fd5d10e4"
  dependencies = [
-  "getrandom 0.2.16",
-  "libredox",
-@@ -7950,7 +7881,7 @@ checksum = "1165225c21bff1f3bbce98f5a1f889949bc902d3575308cc7b0de30b4f6d27c7"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
- 
- [[package]]
-@@ -8023,7 +7954,7 @@ dependencies = [
-  "encoding_rs",
-  "futures-core",
-  "futures-util",
-- "h2 0.3.26",
-+ "h2 0.3.27",
-  "http 0.2.12",
-  "http-body 0.4.6",
-  "hyper 0.14.32",
-@@ -8066,12 +7997,12 @@ dependencies = [
+  "base64 0.22.1",
+  "bytes",
+  "cookie",
+- "cookie_store",
++ "cookie_store 0.22.0",
   "encoding_rs",
+  "futures-channel",
   "futures-core",
-  "futures-util",
-- "h2 0.4.10",
-+ "h2 0.4.12",
-  "http 1.3.1",
-  "http-body 1.0.1",
-  "http-body-util",
-  "hyper 1.6.0",
-- "hyper-rustls 0.27.5",
-+ "hyper-rustls 0.27.7",
-  "hyper-tls",
-  "hyper-util",
-  "js-sys",
-@@ -8082,7 +8013,7 @@ dependencies = [
-  "percent-encoding",
+@@ -8510,7 +8438,7 @@ dependencies = [
+  "mime",
+  "nom 7.1.3",
   "pin-project-lite",
-  "quinn",
-- "rustls 0.23.27",
-+ "rustls 0.23.31",
-  "rustls-native-certs",
-  "rustls-pki-types",
-  "serde",
-@@ -8101,7 +8032,7 @@ dependencies = [
-  "wasm-bindgen-futures",
-  "wasm-streams",
-  "web-sys",
-- "webpki-roots 1.0.0",
-+ "webpki-roots 1.0.2",
+- "reqwest 0.12.24",
++ "reqwest 0.12.27",
+  "thiserror 1.0.69",
  ]
  
- [[package]]
-@@ -8131,25 +8062,27 @@ dependencies = [
- 
- [[package]]
- name = "rfd"
--version = "0.15.0"
-+version = "0.15.4"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "8af382a047821a08aa6bfc09ab0d80ff48d45d8726f7cd8e44891f7cb4a4278e"
-+checksum = "ef2bee61e6cffa4635c72d7d81a84294e28f0930db0ddcb0f66d10244674ebed"
+@@ -8530,17 +8458,17 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "ef2bee61e6cffa4635c72d7d81a84294e28f0930db0ddcb0f66d10244674ebed"
  dependencies = [
   "ashpd",
-- "block2 0.5.1",
-+ "block2 0.6.1",
-+ "dispatch2",
+- "block2 0.6.2",
++ "block2",
+  "dispatch2",
   "glib-sys",
   "gobject-sys",
   "gtk-sys",
   "js-sys",
   "log",
-- "objc2 0.5.2",
-- "objc2-app-kit 0.2.2",
-- "objc2-foundation 0.2.2",
-+ "objc2 0.6.1",
-+ "objc2-app-kit",
-+ "objc2-core-foundation",
-+ "objc2-foundation 0.3.1",
+- "objc2 0.6.3",
++ "objc2",
+  "objc2-app-kit",
+  "objc2-core-foundation",
+- "objc2-foundation 0.3.2",
++ "objc2-foundation",
   "raw-window-handle",
   "wasm-bindgen",
   "wasm-bindgen-futures",
-  "web-sys",
-- "windows-sys 0.48.0",
-+ "windows-sys 0.59.0",
+@@ -8702,19 +8630,6 @@ dependencies = [
+  "semver",
  ]
  
+-[[package]]
+-name = "rustix"
+-version = "0.38.44"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "fdb5bc1ae2baa591800df16c9ca78619bf65c0488b41b96ccec5d11220d8c154"
+-dependencies = [
+- "bitflags 2.10.0",
+- "errno",
+- "libc",
+- "linux-raw-sys 0.4.15",
+- "windows-sys 0.59.0",
+-]
+-
  [[package]]
-@@ -8224,7 +8157,7 @@ checksum = "a6e2b2fd7497540489fa2db285edd43b7ed14c49157157438664278da6e42a7a"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
+ name = "rustix"
+ version = "1.1.2"
+@@ -8724,7 +8639,7 @@ dependencies = [
+  "bitflags 2.10.0",
+  "errno",
+  "libc",
+- "linux-raw-sys 0.11.0",
++ "linux-raw-sys",
+  "windows-sys 0.61.2",
  ]
  
- [[package]]
-@@ -8253,15 +8186,15 @@ dependencies = [
-  "regex",
-  "relative-path",
-  "rustc_version",
-- "syn 2.0.101",
-+ "syn 2.0.104",
-  "unicode-ident",
- ]
+@@ -8777,9 +8692,9 @@ dependencies = [
  
  [[package]]
- name = "rust_decimal"
--version = "1.37.1"
-+version = "1.37.2"
+ name = "rustls-pki-types"
+-version = "1.13.1"
++version = "1.13.2"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "faa7de2ba56ac291bd90c6b9bece784a52ae1411f9506544b3eae36dd2356d50"
-+checksum = "b203a6425500a03e0919c42d3c47caca51e79f1132046626d2c8871c5092035d"
+-checksum = "708c0f9d5f54ba0272468c1d306a52c495b31fa155e91bc25371e6df7996908c"
++checksum = "21e6f2ab2928ca4291b86736a8bd920a277a399bba1589409d72154ff87c1282"
  dependencies = [
-  "arrayvec",
-  "borsh",
-@@ -8275,9 +8208,9 @@ dependencies = [
+  "web-time",
+  "zeroize",
+@@ -8814,9 +8729,9 @@ checksum = "b39cdef0fa800fc44525c84ccb54a029961a8215f9619753635a9c0d2538d46d"
  
  [[package]]
- name = "rustc-demangle"
--version = "0.1.24"
-+version = "0.1.26"
+ name = "ryu"
+-version = "1.0.20"
++version = "1.0.21"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "719b953e2095829ee67db738b3bfa9fa368c94900df327b3f07fe6e794d2fe1f"
-+checksum = "56f7d92ca342cea22a06f2121d944b4fd82af56988c270852495420f961d4ace"
+-checksum = "28d3b2b1366ec20994f1fd18c3c594f05c5dd4bc44d8bb0c1c632c8d6829481f"
++checksum = "62049b2877bf12821e8f9ad256ee38fdc31db7387ec2d3b3f403024de2034aea"
  
  [[package]]
- name = "rustc-hash"
-@@ -8334,14 +8267,14 @@ dependencies = [
+ name = "same-file"
+@@ -9103,9 +9018,9 @@ dependencies = [
  
  [[package]]
- name = "rustls"
--version = "0.23.27"
-+version = "0.23.31"
+ name = "serde_json"
+-version = "1.0.145"
++version = "1.0.146"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "730944ca083c1c233a75c09f199e973ca499344a2b7ba9e755c457e86fb4a321"
-+checksum = "c0ebcbd2f03de0fc1122ad9bb24b127a5a6cd51d72604a3f3c50ac459762b6cc"
+-checksum = "402a6f66d8c709116cf22f558eab210f5a50187f702eb4d7e5ef38d9a7f1c79c"
++checksum = "217ca874ae0207aac254aa02c957ded05585a90892cc8d87f9e5fa49669dadd8"
  dependencies = [
-  "once_cell",
-  "ring",
-  "rustls-pki-types",
-- "rustls-webpki 0.103.3",
-+ "rustls-webpki 0.103.4",
-  "subtle",
-  "zeroize",
- ]
-@@ -8355,7 +8288,7 @@ dependencies = [
-  "openssl-probe",
-  "rustls-pki-types",
-  "schannel",
-- "security-framework 3.2.0",
-+ "security-framework 3.3.0",
- ]
- 
- [[package]]
-@@ -8389,9 +8322,9 @@ dependencies = [
+  "indexmap 2.12.1",
+  "itoa",
+@@ -9170,9 +9085,9 @@ dependencies = [
  
  [[package]]
- name = "rustls-webpki"
--version = "0.103.3"
-+version = "0.103.4"
+ name = "serde_spanned"
+-version = "1.0.3"
++version = "1.0.4"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "e4a72fe2bcf7a6ac6fd7d0b9e5cb68aeb7d4c0a0271730218b3e92d43b4eb435"
-+checksum = "0a17884ae0c1b773f1ccd2bd4a8c72f16da897310a98b0e84bf349ad5ead92fc"
+-checksum = "e24345aa0fe688594e73770a5f6d1b216508b4f93484c0026d521acd30134392"
++checksum = "f8bbf91e5a4d6315eee45e704372590b30e260ee83af6639d64557f51b067776"
  dependencies = [
-  "ring",
-  "rustls-pki-types",
-@@ -8400,9 +8333,9 @@ dependencies = [
- 
- [[package]]
- name = "rustversion"
--version = "1.0.20"
-+version = "1.0.21"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "eded382c5f5f786b989652c49544c4877d9f015cc22e145a5ea8ea66c2921cd2"
-+checksum = "8a0d197bd2c9dc6e53b84da9556a69ba4cdfab8619eb41a8bd1cc2027a0f6b1d"
- 
- [[package]]
- name = "ryu"
-@@ -8465,6 +8398,18 @@ dependencies = [
-  "serde_json",
- ]
- 
-+[[package]]
-+name = "schemars"
-+version = "1.0.4"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "82d20c4491bc164fa2f6c5d44565947a52ad80b9505d8e36f8d54c27c739fcd0"
-+dependencies = [
-+ "dyn-clone",
-+ "ref-cast",
-+ "serde",
-+ "serde_json",
-+]
-+
- [[package]]
- name = "schemars_derive"
- version = "0.8.22"
-@@ -8474,7 +8419,7 @@ dependencies = [
-  "proc-macro2",
-  "quote",
-  "serde_derive_internals",
-- "syn 2.0.101",
-+ "syn 2.0.104",
+  "serde_core",
  ]
+@@ -9342,9 +9257,9 @@ dependencies = [
  
  [[package]]
-@@ -8486,7 +8431,7 @@ dependencies = [
-  "proc-macro2",
-  "quote",
-  "serde_derive_internals",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
+ name = "shell-words"
+-version = "1.1.0"
++version = "1.1.1"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "24188a676b6ae68c3b2cb3a01be17fbf7240ce009799bb56d5b1409051e78fde"
++checksum = "dc6fe69c597f9c37bfeeeeeb33da3530379845f10be461a66d16d03eca2ded77"
  
  [[package]]
-@@ -8513,9 +8458,9 @@ dependencies = [
+ name = "shellexpand"
+@@ -9404,9 +9319,9 @@ dependencies = [
  
  [[package]]
- name = "sdd"
--version = "3.0.8"
-+version = "3.0.10"
+ name = "simd-adler32"
+-version = "0.3.7"
++version = "0.3.8"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "584e070911c7017da6cb2eb0788d09f43d789029b5877d3e5ecc8acf86ceee21"
-+checksum = "490dcfcbfef26be6800d11870ff2df8774fa6e86d047e3e8c8a76b25655e41ca"
+-checksum = "d66dc143e6b11c1eddc06d5c423cfc97062865baf299914ab64caa38182078fe"
++checksum = "e320a6c5ad31d271ad523dcf3ad13e2767ad8b1cb8f047f75a8aeaf8da139da2"
  
  [[package]]
- name = "seahash"
-@@ -8567,12 +8512,12 @@ dependencies = [
+ name = "simdutf8"
+@@ -9506,24 +9421,24 @@ dependencies = [
  
  [[package]]
- name = "security-framework"
--version = "3.2.0"
-+version = "3.3.0"
+ name = "softbuffer"
+-version = "0.4.6"
++version = "0.4.8"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "271720403f46ca04f7ba6f55d438f8bd878d6b8ca0a1046e8228c4145bcbb316"
-+checksum = "80fb1d92c5028aa318b4b8bd7302a5bfcf48be96a37fc6fc790f806b0004ee0c"
- dependencies = [
-  "bitflags 2.9.1",
-- "core-foundation 0.10.0",
-+ "core-foundation 0.10.1",
-  "core-foundation-sys",
-  "libc",
-  "security-framework-sys",
-@@ -8652,7 +8597,7 @@ checksum = "5b0276cf7f2c73365f7157c8123c21cd9a50fbbd844757af28ca1f5925fc2a00"
+-checksum = "18051cdd562e792cad055119e0cdb2cfc137e44e3987532e0f9659a77931bb08"
++checksum = "aac18da81ebbf05109ab275b157c22a653bb3c12cf884450179942f81bcbf6c3"
  dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
+  "bytemuck",
+- "cfg_aliases",
+- "core-graphics",
+- "foreign-types",
+  "js-sys",
+- "log",
+- "objc2 0.5.2",
+- "objc2-foundation 0.2.2",
+- "objc2-quartz-core 0.2.2",
++ "ndk",
++ "objc2",
++ "objc2-core-foundation",
++ "objc2-core-graphics",
++ "objc2-foundation",
++ "objc2-quartz-core",
+  "raw-window-handle",
+- "redox_syscall",
++ "redox_syscall 0.5.18",
++ "tracing",
+  "wasm-bindgen",
+  "web-sys",
+- "windows-sys 0.59.0",
++ "windows-sys 0.61.2",
  ]
  
  [[package]]
-@@ -8663,7 +8608,7 @@ checksum = "18d26a20a969b9e3fdf2fc2d9f21eda6c40e2de84c9408bb5d3b05d499aae711"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
+@@ -9563,17 +9478,15 @@ dependencies = [
  
  [[package]]
-@@ -8718,14 +8663,23 @@ checksum = "175ee3e80ae9982737ca543e96133087cbd9a485eecc3bc4de9c1a37b47ea59c"
+ name = "sqlite-wasm-rs"
+-version = "0.4.6"
++version = "0.5.1"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "54e4348c16a3d2e2a45437eff67efc5462b60443de76f61b5d0ed9111c626d9d"
++checksum = "05e98301bf8b0540c7de45ecd760539b9c62f5772aed172f08efba597c11cd5d"
  dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
-+]
-+
-+[[package]]
-+name = "serde_spanned"
-+version = "0.6.9"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "bf41e0cfaf7226dca15e8197172c295a782857fcb97fad1808a166870dee75a3"
-+dependencies = [
-+ "serde",
++ "cc",
++ "hashbrown 0.16.1",
+  "js-sys",
+- "once_cell",
+  "thiserror 2.0.17",
+- "tokio",
+  "wasm-bindgen",
+- "wasm-bindgen-futures",
+- "web-sys",
  ]
  
  [[package]]
- name = "serde_spanned"
--version = "0.6.8"
-+version = "1.0.0"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "87607cb1398ed59d48732e575a4c28a7a8ebf2454b964fe3f224f2afc07909e1"
-+checksum = "40734c41988f7306bb04f0ecf60ec0f3f1caa34290e4e8ea471dcd3346483b83"
+@@ -9790,7 +9703,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "f3a753bdc39c07b192151523a3f77cd0394aa75413802c883a0f6f6a0e5ee2e7"
  dependencies = [
-  "serde",
- ]
-@@ -8744,15 +8698,17 @@ dependencies = [
+  "bitflags 2.10.0",
+- "block2 0.6.2",
++ "block2",
+  "core-foundation 0.10.1",
+  "core-graphics",
+  "crossbeam-channel",
+@@ -9807,9 +9720,9 @@ dependencies = [
+  "ndk",
+  "ndk-context",
+  "ndk-sys",
+- "objc2 0.6.3",
++ "objc2",
+  "objc2-app-kit",
+- "objc2-foundation 0.3.2",
++ "objc2-foundation",
+  "once_cell",
+  "parking_lot",
+  "raw-window-handle",
+@@ -9859,9 +9772,9 @@ checksum = "61c41af27dd6d1e27b1b16b489db798443478cef1f06a660c96db617ba5de3b1"
  
  [[package]]
- name = "serde_with"
--version = "3.12.0"
-+version = "3.14.0"
+ name = "tauri"
+-version = "2.9.4"
++version = "2.9.5"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "d6b6f7f2fcb69f747921f79f3926bd1e203fce4fef62c268dd3abfb6d86029aa"
-+checksum = "f2c45cd61fefa9db6f254525d46e392b852e0e61d9a1fd36e5bd183450a556d5"
+-checksum = "15524fc7959bfcaa051ba6d0b3fb1ef18e978de2176c7c6acb977f7fd14d35c7"
++checksum = "8a3868da5508446a7cd08956d523ac3edf0a8bc20bf7e4038f9a95c2800d2033"
  dependencies = [
-  "base64 0.22.1",
-  "chrono",
-  "hex",
-  "indexmap 1.9.3",
-- "indexmap 2.9.0",
-+ "indexmap 2.10.0",
-+ "schemars 0.9.0",
-+ "schemars 1.0.4",
+  "anyhow",
+  "bytes",
+@@ -9879,15 +9792,15 @@ dependencies = [
+  "log",
+  "mime",
+  "muda",
+- "objc2 0.6.3",
++ "objc2",
+  "objc2-app-kit",
+- "objc2-foundation 0.3.2",
++ "objc2-foundation",
+  "objc2-ui-kit",
+  "objc2-web-kit",
+  "percent-encoding",
+  "plist",
+  "raw-window-handle",
+- "reqwest 0.12.24",
++ "reqwest 0.12.27",
   "serde",
-  "serde_derive",
   "serde_json",
-@@ -8762,14 +8718,14 @@ dependencies = [
- 
- [[package]]
- name = "serde_with_macros"
--version = "3.12.0"
-+version = "3.14.0"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "8d00caa5193a3c8362ac2b73be6b9e768aa5a4b2f721d8f4b339600c3cb51f8e"
-+checksum = "de90945e6565ce0d9a25098082ed4ee4002e047cb59892c318d66821e14bb30f"
- dependencies = [
-  "darling",
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
- 
- [[package]]
-@@ -8794,7 +8750,7 @@ checksum = "5d69265a08751de7844521fd15003ae0a888e035773ba05695c5c759a6f89eef"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
- 
- [[package]]
-@@ -8872,12 +8828,13 @@ dependencies = [
- 
- [[package]]
- name = "shared_child"
--version = "1.0.2"
-+version = "1.1.1"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "7e297bd52991bbe0686c086957bee142f13df85d1e79b0b21630a99d374ae9dc"
-+checksum = "1e362d9935bc50f019969e2f9ecd66786612daae13e8f277be7bfb66e8bed3f7"
- dependencies = [
-  "libc",
-- "windows-sys 0.59.0",
-+ "sigchld",
-+ "windows-sys 0.60.2",
- ]
- 
- [[package]]
-@@ -8901,6 +8858,17 @@ version = "1.3.0"
- source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "0fda2ff0d084019ba4d7c6f371c95d8fd75ce3524c3cb8fb653a3023f6323e64"
- 
-+[[package]]
-+name = "sigchld"
-+version = "0.2.4"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "47106eded3c154e70176fc83df9737335c94ce22f821c32d17ed1db1f83badb1"
-+dependencies = [
-+ "libc",
-+ "os_pipe",
-+ "signal-hook",
-+]
-+
- [[package]]
- name = "signal-hook"
- version = "0.3.18"
-@@ -8913,9 +8881,9 @@ dependencies = [
- 
- [[package]]
- name = "signal-hook-registry"
--version = "1.4.5"
-+version = "1.4.6"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "9203b8055f63a2a00e2f593bb0510367fe707d7ff1e5c872de2f537b339e5410"
-+checksum = "b2a4719bff48cee6b39d12c020eeb490953ad2443b7055bd0b21fca26bd8c28b"
- dependencies = [
-  "libc",
- ]
-@@ -8952,12 +8920,9 @@ checksum = "56199f7ddabf13fe5074ce809e7d3f42b42ae711800501b5b16ea82ad029c39d"
- 
- [[package]]
- name = "slab"
--version = "0.4.9"
-+version = "0.4.10"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "8f92a496fb766b417c996b9c5e57daf2f7ad3b0bebe1ccfca4856390e3d3bb67"
--dependencies = [
-- "autocfg",
--]
-+checksum = "04dc19736151f35336d325007ac991178d504a119863a2fcb3758cdb5e52c50d"
- 
- [[package]]
- name = "smallvec"
-@@ -8970,9 +8935,9 @@ dependencies = [
- 
- [[package]]
- name = "socket2"
--version = "0.5.9"
-+version = "0.5.10"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "4f5fd57c80058a56cf5c777ab8a126398ece8e442983605d280a44ce79d0edef"
-+checksum = "e22376abed350d73dd1cd119b57ffccad95b4e585a7cda43e286245ce23c0678"
- dependencies = [
-  "libc",
-  "windows-sys 0.52.0",
-@@ -9099,15 +9064,14 @@ dependencies = [
- 
- [[package]]
- name = "strum_macros"
--version = "0.27.1"
-+version = "0.27.2"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "c77a8c5abcaf0f9ce05d62342b7d298c346515365c36b673df4ebe3ced01fde8"
-+checksum = "7695ce3845ea4b33927c055a39dc438a45b059f7c1b3d91d38d10355fb8cbca7"
- dependencies = [
-  "heck 0.5.0",
-  "proc-macro2",
-  "quote",
-- "rustversion",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
- 
- [[package]]
-@@ -9140,9 +9104,9 @@ dependencies = [
- 
- [[package]]
- name = "syn"
--version = "2.0.101"
-+version = "2.0.104"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "8ce2b7fc941b3a24138a0a7cf8e858bfc6a992e7978a068a5c760deb0ed43caf"
-+checksum = "17b6f705963418cdb9927482fa304bc562ece2fdd4f616084c50b7023b435a40"
- dependencies = [
-  "proc-macro2",
-  "quote",
-@@ -9172,7 +9136,7 @@ checksum = "728a70f3dbaf5bab7f0c4b1ac8d7ae5ea60a4b5549c8a5914361c99147a709d2"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
- 
- [[package]]
-@@ -9186,9 +9150,9 @@ dependencies = [
- 
- [[package]]
- name = "sysinfo"
--version = "0.36.0"
-+version = "0.36.1"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "aab138f5c1bb35231de19049060a87977ad23e04f2303e953bc5c2947ac7dec4"
-+checksum = "252800745060e7b9ffb7b2badbd8b31cfa4aa2e61af879d0a3bf2a317c20217d"
- dependencies = [
-  "libc",
-  "memchr",
-@@ -9249,7 +9213,7 @@ dependencies = [
-  "cfg-expr",
-  "heck 0.5.0",
-  "pkg-config",
-- "toml",
-+ "toml 0.8.23",
-  "version-compare",
- ]
- 
-@@ -9260,7 +9224,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "49c380ca75a231b87b6c9dd86948f035012e7171d1a7c40a9c2890489a7ffd8a"
- dependencies = [
-  "bitflags 2.9.1",
-- "core-foundation 0.10.0",
-+ "core-foundation 0.10.1",
-  "core-graphics",
-  "crossbeam-channel",
-  "dispatch",
-@@ -9277,7 +9241,7 @@ dependencies = [
-  "ndk-context",
-  "ndk-sys",
-  "objc2 0.6.1",
-- "objc2-app-kit 0.3.1",
-+ "objc2-app-kit",
-  "objc2-foundation 0.3.1",
-  "once_cell",
-  "parking_lot",
-@@ -9300,7 +9264,7 @@ checksum = "f4e16beb8b2ac17db28eab8bca40e62dbfbb34c0fcdc6d9826b11b7b5d047dfd"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
- 
- [[package]]
-@@ -9348,7 +9312,7 @@ dependencies = [
-  "mime",
-  "muda",
-  "objc2 0.6.1",
-- "objc2-app-kit 0.3.1",
-+ "objc2-app-kit",
-  "objc2-foundation 0.3.1",
-  "objc2-ui-kit",
-  "percent-encoding",
-@@ -9394,7 +9358,7 @@ dependencies = [
+  "serde_repr",
+@@ -9926,7 +9839,7 @@ dependencies = [
   "serde_json",
   "tauri-utils",
   "tauri-winres",
-- "toml",
-+ "toml 0.8.23",
+- "toml 0.9.8",
++ "toml 0.9.10+spec-1.1.0",
   "walkdir",
  ]
  
-@@ -9416,7 +9380,7 @@ dependencies = [
-  "serde",
-  "serde_json",
-  "sha2",
-- "syn 2.0.101",
-+ "syn 2.0.104",
-  "tauri-utils",
-  "thiserror 2.0.12",
-  "time",
-@@ -9434,16 +9398,16 @@ dependencies = [
-  "heck 0.5.0",
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
-  "tauri-codegen",
-  "tauri-utils",
- ]
- 
- [[package]]
- name = "tauri-plugin"
--version = "2.3.0"
-+version = "2.3.1"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "1d9a0bd00bf1930ad1a604d08b0eb6b2a9c1822686d65d7f4731a7723b8901d3"
-+checksum = "5bd5c1e56990c70a906ef67a9851bbdba9136d26075ee9a2b19c8b46986b3e02"
- dependencies = [
-  "anyhow",
-  "glob",
-@@ -9452,7 +9416,7 @@ dependencies = [
+@@ -9984,7 +9897,7 @@ dependencies = [
   "serde",
   "serde_json",
   "tauri-utils",
-- "toml",
-+ "toml 0.8.23",
+- "toml 0.9.8",
++ "toml 0.9.10+spec-1.1.0",
   "walkdir",
  ]
  
-@@ -9473,9 +9437,9 @@ dependencies = [
+@@ -10020,7 +9933,7 @@ dependencies = [
+  "thiserror 2.0.17",
+  "tracing",
+  "url",
+- "windows-registry",
++ "windows-registry 0.5.3",
+  "windows-result 0.3.4",
+ ]
  
- [[package]]
- name = "tauri-plugin-dialog"
--version = "2.3.0"
-+version = "2.3.2"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "1aefb14219b492afb30b12647b5b1247cadd2c0603467310c36e0f7ae1698c28"
-+checksum = "37e5858cc7b455a73ab4ea2ebc08b5be33682c00ff1bf4cad5537d4fb62499d9"
- dependencies = [
-  "log",
-  "raw-window-handle",
-@@ -9507,7 +9471,7 @@ dependencies = [
+@@ -10060,7 +9973,7 @@ dependencies = [
   "tauri-plugin",
   "tauri-utils",
-  "thiserror 2.0.12",
-- "toml",
-+ "toml 0.8.23",
+  "thiserror 2.0.17",
+- "toml 0.9.8",
++ "toml 0.9.10+spec-1.1.0",
   "url",
  ]
  
-@@ -9677,7 +9641,7 @@ dependencies = [
-  "tokio",
-  "url",
-  "windows-sys 0.60.2",
-- "zip 4.2.0",
-+ "zip 4.3.0",
- ]
+@@ -10071,11 +9984,11 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "c00685aceab12643cf024f712ab0448ba8fcadf86f2391d49d2e5aa732aacc70"
+ dependencies = [
+  "bytes",
+- "cookie_store",
++ "cookie_store 0.21.1",
+  "data-url",
+  "http 1.4.0",
+  "regex",
+- "reqwest 0.12.24",
++ "reqwest 0.12.27",
+  "schemars 0.8.22",
+  "serde",
+  "serde_json",
+@@ -10098,8 +10011,8 @@ dependencies = [
+  "byte-unit",
+  "fern",
+  "log",
+- "objc2 0.6.3",
+- "objc2-foundation 0.3.2",
++ "objc2",
++ "objc2-foundation",
+  "serde",
+  "serde_json",
+  "serde_repr",
+@@ -10218,7 +10131,7 @@ dependencies = [
+  "minisign-verify",
+  "osakit",
+  "percent-encoding",
+- "reqwest 0.12.24",
++ "reqwest 0.12.27",
+  "semver",
+  "serde",
+  "serde_json",
+@@ -10260,7 +10173,7 @@ dependencies = [
+  "gtk",
+  "http 1.4.0",
+  "jni",
+- "objc2 0.6.3",
++ "objc2",
+  "objc2-ui-kit",
+  "objc2-web-kit",
+  "raw-window-handle",
+@@ -10276,17 +10189,17 @@ dependencies = [
  
  [[package]]
-@@ -9728,7 +9692,7 @@ dependencies = [
+ name = "tauri-runtime-wry"
+-version = "2.9.2"
++version = "2.9.3"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "7950f3bde6bcca6655bc5e76d3d6ec587ceb81032851ab4ddbe1f508bdea2729"
++checksum = "187a3f26f681bdf028f796ccf57cf478c1ee422c50128e5a0a6ebeb3f5910065"
+ dependencies = [
+  "gtk",
+  "http 1.4.0",
   "jni",
   "log",
-  "objc2 0.6.1",
-- "objc2-app-kit 0.3.1",
-+ "objc2-app-kit",
-  "objc2-foundation 0.3.1",
+- "objc2 0.6.3",
++ "objc2",
+  "objc2-app-kit",
+- "objc2-foundation 0.3.2",
++ "objc2-foundation",
   "once_cell",
   "percent-encoding",
-@@ -9775,7 +9739,7 @@ dependencies = [
+  "raw-window-handle",
+@@ -10332,7 +10245,7 @@ dependencies = [
   "serde_with",
   "swift-rs",
-  "thiserror 2.0.12",
-- "toml",
-+ "toml 0.8.23",
+  "thiserror 2.0.17",
+- "toml 0.9.8",
++ "toml 0.9.10+spec-1.1.0",
   "url",
   "urlpattern",
   "uuid",
-@@ -9784,13 +9748,13 @@ dependencies = [
- 
- [[package]]
- name = "tauri-winres"
--version = "0.3.1"
-+version = "0.3.2"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "e8d321dbc6f998d825ab3f0d62673e810c861aac2d0de2cc2c395328f1d113b4"
-+checksum = "7c6d9028d41d4de835e3c482c677a8cb88137ac435d6ff9a71f392d4421576c9"
+@@ -10347,7 +10260,7 @@ checksum = "1087b111fe2b005e42dbdc1990fc18593234238d47453b0c99b7de1c9ab2c1e0"
  dependencies = [
+  "dunce",
   "embed-resource",
-- "indexmap 2.9.0",
-- "toml",
-+ "indexmap 2.10.0",
-+ "toml 0.9.5",
+- "toml 0.9.8",
++ "toml 0.9.10+spec-1.1.0",
  ]
  
  [[package]]
-@@ -9849,7 +9813,7 @@ checksum = "4fee6c4efc90059e10f81e6d42c60a18f76588c3d74cb83a0b242a2b6c7504c1"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
- 
- [[package]]
-@@ -9860,17 +9824,16 @@ checksum = "7f7cf42b4507d8ea322120659672cf1b9dbb93f8f2d4ecfd6e51350ff5b17a1d"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
+@@ -10371,7 +10284,7 @@ dependencies = [
+  "fastrand",
+  "getrandom 0.3.4",
+  "once_cell",
+- "rustix 1.1.2",
++ "rustix",
+  "windows-sys 0.61.2",
  ]
  
- [[package]]
- name = "thread_local"
--version = "1.1.8"
-+version = "1.1.9"
+@@ -10401,7 +10314,7 @@ version = "0.4.3"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "8b9ef9bad013ada3808854ceac7b46812a6465ba368859a37e2100283d2d719c"
-+checksum = "f60246a4944f24f6e018aa17cdeffb7818b76356965d03b07d6a9886e8962185"
- dependencies = [
-  "cfg-if",
-- "once_cell",
- ]
- 
- [[package]]
-@@ -9971,7 +9934,7 @@ checksum = "6e06d43f1345a3bcd39f6a56dbb7dcab2ba47e68e8ac134855e7e2bdbaf8cab8"
+ checksum = "60b8cb979cb11c32ce1603f8137b22262a9d131aaa5c37b5678025f22b8becd0"
  dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
+- "rustix 1.1.2",
++ "rustix",
+  "windows-sys 0.60.2",
  ]
  
- [[package]]
-@@ -10000,7 +9963,7 @@ version = "0.26.2"
- source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "8e727b36a1a0e8b74c376ac2211e40c2c8af09fb4013c60d910495810f008e9b"
+@@ -10558,7 +10471,7 @@ checksum = "ff360e02eab121e0bc37a2d3b4d4dc622e6eda3a8e5253d5435ecf5bd4c68408"
  dependencies = [
-- "rustls 0.23.27",
-+ "rustls 0.23.31",
-  "tokio",
- ]
- 
-@@ -10042,21 +10005,45 @@ dependencies = [
+  "bytes",
+  "libc",
+- "mio 1.1.0",
++ "mio 1.1.1",
+  "parking_lot",
+  "pin-project-lite",
+  "signal-hook-registry",
+@@ -10649,14 +10562,14 @@ dependencies = [
  
  [[package]]
  name = "toml"
--version = "0.8.22"
-+version = "0.8.23"
+-version = "0.9.8"
++version = "0.9.10+spec-1.1.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "05ae329d1f08c4d17a59bed7ff5b5a769d062e64a62d34a3261b219e62cd5aae"
-+checksum = "dc1beb996b9d83529a9e75c17a1686767d148d70663143c7854d8b4a09ced362"
+-checksum = "f0dc8b1fb61449e27716ec0e1bdf0f6b8f3e8f6b05391e8497b8b6d7804ea6d8"
++checksum = "0825052159284a1a8b4d6c0c86cbc801f2da5afd2b225fa548c72f2e74002f48"
  dependencies = [
-  "serde",
-- "serde_spanned",
-- "toml_datetime",
-- "toml_edit 0.22.26",
-+ "serde_spanned 0.6.9",
-+ "toml_datetime 0.6.11",
-+ "toml_edit 0.22.27",
-+]
-+
-+[[package]]
-+name = "toml"
-+version = "0.9.5"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "75129e1dc5000bfbaa9fee9d1b21f974f9fbad9daec557a521ee6e080825f6e8"
-+dependencies = [
-+ "indexmap 2.10.0",
-+ "serde",
-+ "serde_spanned 1.0.0",
-+ "toml_datetime 0.7.0",
-+ "toml_parser",
-+ "toml_writer",
-+ "winnow 0.7.12",
- ]
+  "indexmap 2.12.1",
+  "serde_core",
+- "serde_spanned 1.0.3",
+- "toml_datetime 0.7.3",
++ "serde_spanned 1.0.4",
++ "toml_datetime 0.7.5+spec-1.1.0",
+  "toml_parser",
+  "toml_writer",
+  "winnow 0.7.14",
+@@ -10673,9 +10586,9 @@ dependencies = [
  
  [[package]]
  name = "toml_datetime"
--version = "0.6.9"
-+version = "0.6.11"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "22cddaf88f4fbc13c51aebbf5f8eceb5c7c5a9da2ac40a13519eb5b0a0e8f11c"
-+dependencies = [
-+ "serde",
-+]
-+
-+[[package]]
-+name = "toml_datetime"
-+version = "0.7.0"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "3da5db5a963e24bc68be8b17b6fa82814bb22ee8660f192bb182771d498f09a3"
-+checksum = "bade1c3e902f58d73d3f294cd7f20391c1cb2fbcb643b73566bc773971df91e3"
- dependencies = [
-  "serde",
- ]
-@@ -10067,8 +10054,8 @@ version = "0.19.15"
+-version = "0.7.3"
++version = "0.7.5+spec-1.1.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "1b5bb770da30e5cbfde35a2d7b9b8a2c4b8ef89548a7a6aeab5c9a576e3e7421"
+-checksum = "f2cdb639ebbc97961c51720f858597f7f24c4fc295327923af55b74c3c724533"
++checksum = "92e1cfed4a3038bc5a127e35a2d360f145e1f4b971b551a2ba5fd7aedf7e1347"
  dependencies = [
-- "indexmap 2.9.0",
-- "toml_datetime",
-+ "indexmap 2.10.0",
-+ "toml_datetime 0.6.11",
-  "winnow 0.5.40",
+  "serde_core",
  ]
+@@ -10706,30 +10619,30 @@ dependencies = [
  
-@@ -10078,30 +10065,45 @@ version = "0.20.7"
+ [[package]]
+ name = "toml_edit"
+-version = "0.23.7"
++version = "0.23.10+spec-1.0.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "70f427fce4d84c72b5b732388bf4a9f4531b53f74e2887e3ecb2481f68f66d81"
+-checksum = "6485ef6d0d9b5d0ec17244ff7eb05310113c3f316f2d14200d4de56b3cb98f8d"
++checksum = "84c8b9f757e028cee9fa244aea147aab2a9ec09d5325a9b01e0a49730c2b5269"
  dependencies = [
-- "indexmap 2.9.0",
-- "toml_datetime",
-+ "indexmap 2.10.0",
-+ "toml_datetime 0.6.11",
-  "winnow 0.5.40",
+  "indexmap 2.12.1",
+- "toml_datetime 0.7.3",
++ "toml_datetime 0.7.5+spec-1.1.0",
+  "toml_parser",
+  "winnow 0.7.14",
  ]
  
  [[package]]
- name = "toml_edit"
--version = "0.22.26"
-+version = "0.22.27"
+ name = "toml_parser"
+-version = "1.0.4"
++version = "1.0.6+spec-1.1.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "310068873db2c5b3e7659d2cc35d21855dbafa50d1ce336397c666e3cb08137e"
-+checksum = "41fe8c660ae4257887cf66394862d21dbca4a6ddd26f04a3560410406a2f819a"
+-checksum = "c0cbe268d35bdb4bb5a56a2de88d0ad0eb70af5384a99d648cd4b3d04039800e"
++checksum = "a3198b4b0a8e11f09dd03e133c0280504d0801269e9afa46362ffde1cbeebf44"
  dependencies = [
-- "indexmap 2.9.0",
-+ "indexmap 2.10.0",
-  "serde",
-- "serde_spanned",
-- "toml_datetime",
-+ "serde_spanned 0.6.9",
-+ "toml_datetime 0.6.11",
-  "toml_write",
-  "winnow 0.7.12",
+  "winnow 0.7.14",
  ]
  
-+[[package]]
-+name = "toml_parser"
-+version = "1.0.2"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "b551886f449aa90d4fe2bdaa9f4a2577ad2dde302c61ecf262d80b116db95c10"
-+dependencies = [
-+ "winnow 0.7.12",
-+]
-+
  [[package]]
- name = "toml_write"
--version = "0.1.1"
-+version = "0.1.2"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "5d99f8c9a7727884afe522e9bd5edbfc91a3312b36a77b5fb8926e4c31a41801"
-+
-+[[package]]
-+name = "toml_writer"
-+version = "1.0.2"
+ name = "toml_writer"
+-version = "1.0.4"
++version = "1.0.6+spec-1.1.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "bfb942dfe1d8e29a7ee7fcbde5bd2b9a25fb89aa70caea2eba3bee836ff41076"
-+checksum = "fcc842091f2def52017664b53082ecbbeb5c7731092bad69d2c63050401dfd64"
+-checksum = "df8b2b54733674ad286d16267dcfc7a71ed5c776e4ac7aa3c3e2561f7c637bf2"
++checksum = "ab16f14aed21ee8bfd8ec22513f7287cd4a91aa92e44edfe2c17ddd004e92607"
  
  [[package]]
  name = "tonic"
-@@ -10114,7 +10116,7 @@ dependencies = [
-  "axum 0.7.9",
-  "base64 0.22.1",
-  "bytes",
-- "h2 0.4.10",
-+ "h2 0.4.12",
-  "http 1.3.1",
-  "http-body 1.0.1",
-  "http-body-util",
-@@ -10124,7 +10126,7 @@ dependencies = [
-  "percent-encoding",
-  "pin-project",
-  "prost",
-- "socket2 0.5.9",
-+ "socket2 0.5.10",
-  "tokio",
-  "tokio-stream",
-  "tower 0.4.13",
-@@ -10225,13 +10227,13 @@ dependencies = [
+@@ -10792,9 +10705,9 @@ dependencies = [
  
  [[package]]
- name = "tracing-attributes"
--version = "0.1.28"
-+version = "0.1.30"
+ name = "tower-http"
+-version = "0.6.7"
++version = "0.6.8"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "395ae124c09f9e6918a2310af6038fba074bcf474ac352496d5910dd59a2226d"
-+checksum = "81383ab64e72a7a8b8e13130c49e3dab29def6d0c7d76a03087b3cf71c5c6903"
+-checksum = "9cf146f99d442e8e68e585f5d798ccd3cad9a7835b917e09728880a862706456"
++checksum = "d4e6559d53cc268e5031cd8429d05415bc4cb4aefc4aa5d6cc35fbf5b924a1f8"
  dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
+  "bitflags 2.10.0",
+  "bytes",
+@@ -10822,9 +10735,9 @@ checksum = "8df9b6e13f2d32c91b9bd719c00d1958837bc7dec474d94952798cc8e69eeec3"
  
  [[package]]
-@@ -10287,16 +10289,16 @@ dependencies = [
+ name = "tracing"
+-version = "0.1.43"
++version = "0.1.44"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "2d15d90a0b5c19378952d479dc858407149d7bb45a14de0142f6c534b16fc647"
++checksum = "63e71662fa4b2a2c3a26f570f037eb95bb1f85397f3cd8076caed2f026a6d100"
+ dependencies = [
+  "log",
+  "pin-project-lite",
+@@ -10857,9 +10770,9 @@ dependencies = [
  
  [[package]]
- name = "tray-icon"
--version = "0.21.0"
-+version = "0.21.1"
+ name = "tracing-core"
+-version = "0.1.35"
++version = "0.1.36"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "2da75ec677957aa21f6e0b361df0daab972f13a5bee3606de0638fd4ee1c666a"
-+checksum = "a0d92153331e7d02ec09137538996a7786fe679c629c279e82a6be762b7e6fe2"
+-checksum = "7a04e24fab5c89c6a36eb8558c9656f30d81de51dfa4d3b45f26b21d61fa0a6c"
++checksum = "db97caf9d906fbde555dd62fa95ddba9eecfd14cb388e4f491a66d74cd5fb79a"
  dependencies = [
-  "crossbeam-channel",
+  "once_cell",
+  "valuable",
+@@ -10916,11 +10829,11 @@ dependencies = [
   "dirs 6.0.0",
   "libappindicator",
   "muda",
-  "objc2 0.6.1",
-- "objc2-app-kit 0.3.1",
-+ "objc2-app-kit",
+- "objc2 0.6.3",
++ "objc2",
+  "objc2-app-kit",
   "objc2-core-foundation",
   "objc2-core-graphics",
-  "objc2-foundation 0.3.1",
-@@ -10602,9 +10604,9 @@ checksum = "cccddf32554fecc6acb585f82a32a72e28b48f8c4c1883ddfeeeaa96f7d8e519"
+- "objc2-foundation 0.3.2",
++ "objc2-foundation",
+  "once_cell",
+  "png 0.17.16",
+  "serde",
+@@ -11092,9 +11005,9 @@ checksum = "f6ccf251212114b54433ec949fd6a7841275f9ada20dddd2f29e9ceea4501493"
  
  [[package]]
- name = "wasi"
--version = "0.11.0+wasi-snapshot-preview1"
-+version = "0.11.1+wasi-snapshot-preview1"
+ name = "unicode-width"
+-version = "0.2.0"
++version = "0.2.2"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "9c8d87e72b64a3b4db28d11ce29237c246188f4f51057d65a7eab63b7987e423"
-+checksum = "ccf3ec651a847eb01de73ccad15eb7d99f80485de043efb2f370cd654f4ea44b"
- 
- [[package]]
- name = "wasi"
-@@ -10637,7 +10639,7 @@ dependencies = [
-  "log",
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
-  "wasm-bindgen-shared",
- ]
- 
-@@ -10672,7 +10674,7 @@ checksum = "8ae87ea40c9f689fc23f209965b6fb8a99ad69aeeb0231408be24920604395de"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
-  "wasm-bindgen-backend",
-  "wasm-bindgen-shared",
- ]
-@@ -10701,13 +10703,13 @@ dependencies = [
+-checksum = "1fc81956842c57dac11422a97c3b8195a1ff727f06e85c84ed2e8aa277c9a0fd"
++checksum = "b4ac048d71ede7ee76d585517add45da530660ef4390e49b098733c6e897f254"
  
  [[package]]
- name = "wayland-backend"
--version = "0.3.10"
-+version = "0.3.11"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "fe770181423e5fc79d3e2a7f4410b7799d5aab1de4372853de3c6aa13ca24121"
-+checksum = "673a33c33048a5ade91a6b139580fa174e19fb0d23f396dca9fa15f2e1e49b35"
- dependencies = [
-  "cc",
-  "downcast-rs",
-- "rustix 0.38.44",
-+ "rustix 1.0.8",
-  "scoped-tls",
-  "smallvec",
-  "wayland-sys",
-@@ -10715,21 +10717,21 @@ dependencies = [
+ name = "untrusted"
+@@ -11255,9 +11168,9 @@ dependencies = [
  
  [[package]]
- name = "wayland-client"
--version = "0.31.10"
-+version = "0.31.11"
+ name = "wasm-bindgen"
+-version = "0.2.105"
++version = "0.2.106"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "978fa7c67b0847dbd6a9f350ca2569174974cd4082737054dbb7fbb79d7d9a61"
-+checksum = "c66a47e840dc20793f2264eb4b3e4ecb4b75d91c0dd4af04b456128e0bdd449d"
+-checksum = "da95793dfc411fbbd93f5be7715b0578ec61fe87cb1a42b12eb625caa5c5ea60"
++checksum = "0d759f433fa64a2d763d1340820e46e111a7a5ab75f993d1852d70b03dbb80fd"
  dependencies = [
-  "bitflags 2.9.1",
-- "rustix 0.38.44",
-+ "rustix 1.0.8",
-  "wayland-backend",
-  "wayland-scanner",
- ]
+  "cfg-if",
+  "once_cell",
+@@ -11268,9 +11181,9 @@ dependencies = [
  
  [[package]]
- name = "wayland-protocols"
--version = "0.32.8"
-+version = "0.32.9"
+ name = "wasm-bindgen-futures"
+-version = "0.4.55"
++version = "0.4.56"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "779075454e1e9a521794fed15886323ea0feda3f8b0fc1390f5398141310422a"
-+checksum = "efa790ed75fbfd71283bd2521a1cfdc022aabcc28bdcff00851f9e4ae88d9901"
+-checksum = "551f88106c6d5e7ccc7cd9a16f312dd3b5d36ea8b4954304657d5dfba115d4a0"
++checksum = "836d9622d604feee9e5de25ac10e3ea5f2d65b41eac0d9ce72eb5deae707ce7c"
  dependencies = [
-  "bitflags 2.9.1",
-  "wayland-backend",
-@@ -10739,9 +10741,9 @@ dependencies = [
+  "cfg-if",
+  "js-sys",
+@@ -11281,9 +11194,9 @@ dependencies = [
  
  [[package]]
- name = "wayland-protocols-wlr"
--version = "0.3.8"
-+version = "0.3.9"
+ name = "wasm-bindgen-macro"
+-version = "0.2.105"
++version = "0.2.106"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "1cb6cdc73399c0e06504c437fe3cf886f25568dd5454473d565085b36d6a8bbf"
-+checksum = "efd94963ed43cf9938a090ca4f7da58eb55325ec8200c3848963e98dc25b78ec"
+-checksum = "04264334509e04a7bf8690f2384ef5265f05143a4bff3889ab7a3269adab59c2"
++checksum = "48cb0d2638f8baedbc542ed444afc0644a29166f1595371af4fecf8ce1e7eeb3"
  dependencies = [
-  "bitflags 2.9.1",
-  "wayland-backend",
-@@ -10752,9 +10754,9 @@ dependencies = [
+  "quote",
+  "wasm-bindgen-macro-support",
+@@ -11291,9 +11204,9 @@ dependencies = [
  
  [[package]]
- name = "wayland-scanner"
--version = "0.31.6"
-+version = "0.31.7"
+ name = "wasm-bindgen-macro-support"
+-version = "0.2.105"
++version = "0.2.106"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "896fdafd5d28145fce7958917d69f2fd44469b1d4e861cb5961bcbeebc6d1484"
-+checksum = "54cb1e9dc49da91950bdfd8b848c49330536d9d1fb03d4bfec8cae50caa50ae3"
+-checksum = "420bc339d9f322e562942d52e115d57e950d12d88983a14c79b86859ee6c7ebc"
++checksum = "cefb59d5cd5f92d9dcf80e4683949f15ca4b511f4ac0a6e14d4e1ac60c6ecd40"
  dependencies = [
+  "bumpalo",
   "proc-macro2",
-  "quick-xml 0.37.5",
-@@ -10763,9 +10765,9 @@ dependencies = [
+@@ -11304,9 +11217,9 @@ dependencies = [
  
  [[package]]
- name = "wayland-sys"
--version = "0.31.6"
-+version = "0.31.7"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "dbcebb399c77d5aa9fa5db874806ee7b4eba4e73650948e8f93963f128896615"
-+checksum = "34949b42822155826b41db8e5d0c1be3a2bd296c747577a43a3e6daefc296142"
- dependencies = [
-  "dlib",
-  "log",
-@@ -10844,18 +10846,9 @@ checksum = "5f20c57d8d7db6d3b86154206ae5d8fba62dd39573114de97c2cb0578251f8e1"
- 
- [[package]]
- name = "webpki-roots"
--version = "0.26.11"
--source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "521bc38abb08001b01866da9f51eb7c5d647a19260e00054a8c7fd5f9e57f7a9"
--dependencies = [
-- "webpki-roots 1.0.0",
--]
--
--[[package]]
--name = "webpki-roots"
--version = "1.0.0"
-+version = "1.0.2"
+ name = "wasm-bindgen-shared"
+-version = "0.2.105"
++version = "0.2.106"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "2853738d1cc4f2da3a225c18ec6c3721abb31961096e9dbf5ab35fa88b19cfdb"
-+checksum = "7e8983c3ab33d6fb807cfcdad2491c4ea8cbc8ed839181c7dfd9c67c83e261b2"
+-checksum = "76f218a38c84bcb33c25ec7059b07847d465ce0e0a76b995e134a45adcb6af76"
++checksum = "cbc538057e648b67f72a982e708d485b2efa771e1ac05fec311f9f63e5800db4"
  dependencies = [
-  "rustls-pki-types",
+  "unicode-ident",
  ]
-@@ -10882,7 +10875,7 @@ checksum = "1d228f15bba3b9d56dde8bddbee66fa24545bd17b48d5128ccf4a8742b18e431"
+@@ -11332,7 +11245,7 @@ checksum = "673a33c33048a5ade91a6b139580fa174e19fb0d23f396dca9fa15f2e1e49b35"
  dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
+  "cc",
+  "downcast-rs 1.2.1",
+- "rustix 1.1.2",
++ "rustix",
+  "scoped-tls",
+  "smallvec",
+  "wayland-sys",
+@@ -11345,7 +11258,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "c66a47e840dc20793f2264eb4b3e4ecb4b75d91c0dd4af04b456128e0bdd449d"
+ dependencies = [
+  "bitflags 2.10.0",
+- "rustix 1.1.2",
++ "rustix",
+  "wayland-backend",
+  "wayland-scanner",
  ]
+@@ -11399,9 +11312,9 @@ dependencies = [
  
  [[package]]
-@@ -10898,9 +10891,9 @@ dependencies = [
- 
- [[package]]
- name = "weezl"
--version = "0.1.8"
-+version = "0.1.10"
+ name = "web-sys"
+-version = "0.3.82"
++version = "0.3.83"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "3a1f95c0d03a47f4ae1f7a64643a6bb97465d9b740f0fa8f90ea33915c99a9a1"
++checksum = "9b32828d774c412041098d182a8b38b16ea816958e07cf40eec2bc080ae137ac"
+ dependencies = [
+  "js-sys",
+  "wasm-bindgen",
+@@ -11555,10 +11468,10 @@ version = "0.6.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "53a85b86a771b1c87058196170769dd264f66c0782acf1ae6cc51bfd64b39082"
-+checksum = "a751b3277700db47d3e574514de2eced5e54dc8a5436a3bf7a0b248b2cee16f3"
- 
- [[package]]
- name = "winapi"
-@@ -10940,7 +10933,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "d9bec5a31f3f9362f2258fd0e9c9dd61a9ca432e7306cc78c444258f0dce9a9c"
  dependencies = [
-  "objc2 0.6.1",
-- "objc2-app-kit 0.3.1",
-+ "objc2-app-kit",
+- "objc2 0.6.3",
++ "objc2",
+  "objc2-app-kit",
   "objc2-core-foundation",
-  "objc2-foundation 0.3.1",
+- "objc2-foundation 0.3.2",
++ "objc2-foundation",
   "raw-window-handle",
-@@ -10980,7 +10973,7 @@ dependencies = [
-  "windows-interface",
-  "windows-link",
-  "windows-result",
-- "windows-strings 0.4.2",
-+ "windows-strings",
- ]
- 
- [[package]]
-@@ -11002,7 +10995,7 @@ checksum = "a47fddd13af08290e67f4acabf4b459f647552718f683a7b415d290ac744a836"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
- 
- [[package]]
-@@ -11013,7 +11006,7 @@ checksum = "bd9211b69f8dcdfa817bfd14bf1c97c9188afa36f4750130fcdf3f400eca9fa8"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
- 
- [[package]]
-@@ -11034,13 +11027,13 @@ dependencies = [
- 
- [[package]]
- name = "windows-registry"
--version = "0.4.0"
-+version = "0.5.3"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "4286ad90ddb45071efd1a66dfa43eb02dd0dfbae1545ad6cc3c51cf34d7e8ba3"
-+checksum = "5b8a9ed28765efc97bbc954883f4e6796c33a06546ebafacbabee9696967499e"
- dependencies = [
-+ "windows-link",
-  "windows-result",
-- "windows-strings 0.3.1",
-- "windows-targets 0.53.2",
-+ "windows-strings",
- ]
- 
- [[package]]
-@@ -11052,15 +11045,6 @@ dependencies = [
-  "windows-link",
- ]
- 
--[[package]]
--name = "windows-strings"
--version = "0.3.1"
--source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "87fa48cc5d406560701792be122a10132491cff9d0aeb23583cc2dcafc847319"
--dependencies = [
-- "windows-link",
--]
--
- [[package]]
- name = "windows-strings"
- version = "0.4.2"
-@@ -11112,7 +11096,7 @@ version = "0.60.2"
- source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "f2f500e4d28234f72040990ec9d39e3a6b950f9f22d3dba18416c35882612bcb"
- dependencies = [
-- "windows-targets 0.53.2",
-+ "windows-targets 0.53.3",
+  "windows-sys 0.59.0",
+  "windows-version",
+@@ -11720,6 +11633,17 @@ dependencies = [
+  "windows-strings 0.4.2",
  ]
  
++[[package]]
++name = "windows-registry"
++version = "0.6.1"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "02752bf7fbdcce7f2a27a742f798510f3e5ad88dbe84871e5168e2120c3d5720"
++dependencies = [
++ "windows-link 0.2.1",
++ "windows-result 0.4.1",
++ "windows-strings 0.5.1",
++]
++
  [[package]]
-@@ -11163,10 +11147,11 @@ dependencies = [
+ name = "windows-result"
+ version = "0.3.4"
+@@ -12126,15 +12050,14 @@ checksum = "f17a85883d4e6d00e8a97c586de764dabcc06133f7f1d55dce5cdc070ad7fe59"
  
  [[package]]
- name = "windows-targets"
--version = "0.53.2"
-+version = "0.53.3"
+ name = "wl-clipboard-rs"
+-version = "0.9.2"
++version = "0.9.3"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "c66f69fcc9ce11da9966ddb31a40968cad001c5bedeb5c2b82ede4253ab48aef"
-+checksum = "d5fe6031c4041849d7c496a8ded650796e7b6ecc19df1a431c1a363342e5dc91"
+-checksum = "8e5ff8d0e60065f549fafd9d6cb626203ea64a798186c80d8e7df4f8af56baeb"
++checksum = "e9651471a32e87d96ef3a127715382b2d11cc7c8bb9822ded8a7cc94072eb0a3"
  dependencies = [
-+ "windows-link",
-  "windows_aarch64_gnullvm 0.53.0",
-  "windows_aarch64_msvc 0.53.0",
-  "windows_i686_gnu 0.53.0",
-@@ -11405,12 +11390,12 @@ dependencies = [
- 
- [[package]]
- name = "winreg"
--version = "0.52.0"
-+version = "0.55.0"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "a277a57398d4bfa075df44f501a17cfdf8542d224f0d36095a2adc7aee4ef0a5"
-+checksum = "cb5a765337c50e9ec252c2069be9bf91c7df47afb103b642ba3a53bf8101be97"
+  "libc",
+  "log",
+  "os_pipe",
+- "rustix 0.38.44",
+- "tempfile",
++ "rustix",
+  "thiserror 2.0.17",
+  "tree_magic_mini",
+  "wayland-backend",
+@@ -12156,7 +12079,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "728b7d4c8ec8d81cab295e0b5b8a4c263c0d41a785fb8f8c4df284e5411140a2"
  dependencies = [
-  "cfg-if",
-- "windows-sys 0.48.0",
-+ "windows-sys 0.59.0",
- ]
- 
- [[package]]
-@@ -11469,7 +11454,7 @@ dependencies = [
+  "base64 0.22.1",
+- "block2 0.6.2",
++ "block2",
+  "cookie",
+  "crossbeam-channel",
+  "dirs 6.0.0",
+@@ -12171,10 +12094,10 @@ dependencies = [
+  "kuchikiki",
   "libc",
   "ndk",
-  "objc2 0.6.1",
-- "objc2-app-kit 0.3.1",
-+ "objc2-app-kit",
+- "objc2 0.6.3",
++ "objc2",
+  "objc2-app-kit",
   "objc2-core-foundation",
-  "objc2-foundation 0.3.1",
+- "objc2-foundation 0.3.2",
++ "objc2-foundation",
   "objc2-ui-kit",
-@@ -11540,9 +11525,9 @@ checksum = "ec107c4503ea0b4a98ef47356329af139c0a4f7750e621cf2973cd3385ebcb3d"
- 
- [[package]]
- name = "xattr"
--version = "1.5.0"
-+version = "1.5.1"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "0d65cbf2f12c15564212d48f4e3dfb87923d25d611f2aed18f4cb23f0413d89e"
-+checksum = "af3a19837351dc82ba89f8a125e22a3c475f05aba604acc023d62b2739ae2909"
- dependencies = [
-  "libc",
-  "rustix 1.0.8",
-@@ -11593,7 +11578,7 @@ checksum = "38da3c9736e16c5d3c8c597a9aaa5d1fa565d0532ae05e27c24aa62fb32c0ab6"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
-  "synstructure",
- ]
- 
-@@ -11620,7 +11605,6 @@ dependencies = [
-  "serde_repr",
-  "sha1",
-  "static_assertions",
-- "tokio",
-  "tracing",
-  "uds_windows",
-  "windows-sys 0.52.0",
-@@ -11654,13 +11638,14 @@ dependencies = [
-  "ordered-stream",
-  "serde",
-  "serde_repr",
-+ "tokio",
-  "tracing",
-  "uds_windows",
-  "windows-sys 0.59.0",
-  "winnow 0.7.12",
-  "zbus_macros 5.9.0",
-  "zbus_names 4.2.0",
-- "zvariant 5.5.3",
-+ "zvariant 5.6.0",
- ]
- 
- [[package]]
-@@ -11672,7 +11657,7 @@ dependencies = [
-  "proc-macro-crate 3.3.0",
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
-  "zvariant_utils 2.1.0",
- ]
- 
-@@ -11685,9 +11670,9 @@ dependencies = [
-  "proc-macro-crate 3.3.0",
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
-  "zbus_names 4.2.0",
-- "zvariant 5.5.3",
-+ "zvariant 5.6.0",
-  "zvariant_utils 3.2.0",
- ]
- 
-@@ -11711,27 +11696,27 @@ dependencies = [
-  "serde",
-  "static_assertions",
-  "winnow 0.7.12",
-- "zvariant 5.5.3",
-+ "zvariant 5.6.0",
- ]
- 
- [[package]]
- name = "zerocopy"
--version = "0.8.25"
-+version = "0.8.26"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "a1702d9583232ddb9174e01bb7c15a2ab8fb1bc6f227aa1233858c351a3ba0cb"
-+checksum = "1039dd0d3c310cf05de012d8a39ff557cb0d23087fd44cad61df08fc31907a2f"
- dependencies = [
-  "zerocopy-derive",
- ]
- 
- [[package]]
- name = "zerocopy-derive"
--version = "0.8.25"
-+version = "0.8.26"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "28a6e20d751156648aa063f3800b706ee209a32c0b4d9f24be3d980b01be55ef"
-+checksum = "9ecf5b4cc5364572d7f4c329661bcc82724222973f2cab6f050a4e5c22f75181"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
- 
- [[package]]
-@@ -11751,7 +11736,7 @@ checksum = "d71e5d6e06ab090c67b5e44993ec16b72dcbaabc526db883a360057678b48502"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
-  "synstructure",
- ]
- 
-@@ -11772,7 +11757,7 @@ checksum = "ce36e65b0d2999d2aafac989fb249189a141aee1f53c612c1f37d72631959f69"
+  "objc2-web-kit",
+  "once_cell",
+@@ -12231,7 +12154,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "9993aa5be5a26815fe2c3eacfc1fde061fc1a1f094bf1ad2a18bf9c495dd7414"
  dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
+  "gethostname",
+- "rustix 1.1.2",
++ "rustix",
+  "x11rb-protocol",
  ]
  
- [[package]]
-@@ -11788,9 +11773,9 @@ dependencies = [
- 
- [[package]]
- name = "zerovec"
--version = "0.11.2"
-+version = "0.11.4"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "4a05eb080e015ba39cc9e23bbe5e7fb04d5fb040350f99f34e338d5fdd294428"
-+checksum = "e7aa2bd55086f1ab526693ecbe444205da57e25f4489879da80635a46d90e73b"
+@@ -12248,7 +12171,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "32e45ad4206f6d2479085147f02bc2ef834ac85886624a23575ae137c8aa8156"
  dependencies = [
-  "yoke",
-  "zerofrom",
-@@ -11805,7 +11790,7 @@ checksum = "5b96237efa0c878c64bd89c436f661be4e46b2f3eff1ebb976f7ef2321d2f58f"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
+  "libc",
+- "rustix 1.1.2",
++ "rustix",
  ]
  
  [[package]]
-@@ -11825,7 +11810,7 @@ dependencies = [
-  "flate2",
-  "getrandom 0.3.3",
-  "hmac",
-- "indexmap 2.9.0",
-+ "indexmap 2.10.0",
-  "lzma-rs",
-  "memchr",
-  "pbkdf2",
-@@ -11840,21 +11825,21 @@ dependencies = [
- 
- [[package]]
- name = "zip"
--version = "4.2.0"
-+version = "4.3.0"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "95ab361742de920c5535880f89bbd611ee62002bf11341d16a5f057bb8ba6899"
-+checksum = "9aed4ac33e8eb078c89e6cbb1d5c4c7703ec6d299fc3e7c3695af8f8b423468b"
- dependencies = [
-  "arbitrary",
-  "crc32fast",
-- "indexmap 2.9.0",
-+ "indexmap 2.10.0",
-  "memchr",
- ]
+@@ -12517,9 +12440,9 @@ dependencies = [
  
  [[package]]
  name = "zlib-rs"
--version = "0.5.0"
-+version = "0.5.1"
+-version = "0.5.2"
++version = "0.5.4"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "868b928d7949e09af2f6086dfc1e01936064cc7a819253bce650d4e2a2d63ba8"
-+checksum = "626bd9fa9734751fc50d6060752170984d7053f5a39061f524cda68023d4db8a"
+-checksum = "2f06ae92f42f5e5c42443fd094f245eb656abf56dd7cce9b8b263236565e00f2"
++checksum = "51f936044d677be1a1168fae1d03b583a285a5dd9d8cbf7b24c23aa1fc775235"
  
  [[package]]
- name = "zopfli"
-@@ -11906,21 +11891,21 @@ dependencies = [
-  "enumflags2",
-  "serde",
-  "static_assertions",
-- "url",
-  "zvariant_derive 4.2.0",
- ]
- 
- [[package]]
- name = "zvariant"
--version = "5.5.3"
-+version = "5.6.0"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "9d30786f75e393ee63a21de4f9074d4c038d52c5b1bb4471f955db249f9dffb1"
-+checksum = "d91b3680bb339216abd84714172b5138a4edac677e641ef17e1d8cb1b3ca6e6f"
- dependencies = [
-  "endi",
-  "enumflags2",
-  "serde",
-+ "url",
-  "winnow 0.7.12",
-- "zvariant_derive 5.5.3",
-+ "zvariant_derive 5.6.0",
-  "zvariant_utils 3.2.0",
- ]
- 
-@@ -11933,20 +11918,20 @@ dependencies = [
-  "proc-macro-crate 3.3.0",
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
-  "zvariant_utils 2.1.0",
- ]
- 
- [[package]]
- name = "zvariant_derive"
--version = "5.5.3"
-+version = "5.6.0"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "75fda702cd42d735ccd48117b1630432219c0e9616bf6cb0f8350844ee4d9580"
-+checksum = "3a8c68501be459a8dbfffbe5d792acdd23b4959940fc87785fb013b32edbc208"
- dependencies = [
-  "proc-macro-crate 3.3.0",
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
-  "zvariant_utils 3.2.0",
- ]
- 
-@@ -11958,7 +11943,7 @@ checksum = "c51bcff7cc3dbb5055396bcf774748c3dab426b4b8659046963523cee4808340"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.101",
-+ "syn 2.0.104",
- ]
- 
- [[package]]
-@@ -11971,6 +11956,6 @@ dependencies = [
-  "quote",
-  "serde",
-  "static_assertions",
-- "syn 2.0.101",
-+ "syn 2.0.104",
-  "winnow 0.7.12",
- ]
+ name = "zune-core"
 diff --git a/Cargo.toml b/Cargo.toml
-index c560a9b64..718574be8 100644
+index aa9aea478..11e2a4194 100644
 --- a/Cargo.toml
 +++ b/Cargo.toml
-@@ -5,7 +5,7 @@ resolver = "2"
- [workspace.dependencies]
- bstr = "1.11.1"
+@@ -65,7 +65,7 @@ gitbutler-workspace = { path = "crates/gitbutler-workspace" }
+ 
+ bstr = "1.12.1"
  # Add the `tracing` or `tracing-detail` features to see more of gitoxide in the logs. Useful to see which programs it invokes.
--gix = { version = "0.73.0", git = "https://github.com/GitoxideLabs/gitoxide", branch = "main", default-features = false, features = [
-+gix = { version = "0.73.0", default-features = false, features = [
+-gix = { version = "0.75.0", git = "https://github.com/GitoxideLabs/gitoxide", branch = "main", default-features = false, features = [
++gix = { version = "0.76.0", default-features = false, features = [
  ] }
+ ts-rs = { version = "11.1.0", features = ["serde-compat", "no-serde-warnings"] }
  gix-testtools = "0.16.1"
- insta = "1.43.1"
+diff --git a/crates/gitbutler-git/Cargo.toml b/crates/gitbutler-git/Cargo.toml
+index 6a2272521..265fb1a25 100644
+--- a/crates/gitbutler-git/Cargo.toml
++++ b/crates/gitbutler-git/Cargo.toml
+@@ -62,7 +62,7 @@ windows = { version = "0.62.0", features = [
+ ] }
+ tokio = { workspace = true, optional = true, features = ["sync", "rt"] }
+ # TODO: use released version once published.
+-file-id = { git = "https://github.com/notify-rs/notify", rev = "978fe719b066a8ce76b9a9d346546b1569eecfb6", version = "0.2.3" }
++file-id = { version = "0.2.3" }
+ 
+ [dev-dependencies]
+ snapbox.workspace = true
diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
index b6d57500c051..193bcff0d2c9 100644
--- a/pkgs/by-name/gi/gitbutler/package.nix
+++ b/pkgs/by-name/gi/gitbutler/package.nix
@@ -25,7 +25,8 @@
   turbo,
   webkitgtk_4_1,
   wrapGAppsHook4,
-  yq,
+  dart-sass,
+  fetchpatch,
 }:
 
 let
@@ -37,39 +38,48 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gitbutler";
-  version = "0.15.10";
+  version = "0.18.3";
 
   src = fetchFromGitHub {
     owner = "gitbutlerapp";
     repo = "gitbutler";
     tag = "release/${finalAttrs.version}";
-    hash = "sha256-6sRSH7OSprOsRMoORjy9HI8SoOAXqPak2kqtgRx2bWI=";
+    hash = "sha256-N/xs63QjqEgDXAOEZpzBRl1QrwDlcYyFWSyNlku6tKw=";
   };
 
   # Workaround for https://github.com/NixOS/nixpkgs/issues/359340
-  cargoPatches = [ ./gix-from-crates-io.patch ];
+  cargoPatches = [
+    ./gix-from-crates-io.patch
+
+    # This allows building tests with release mode instead of setting checkType = "debug";
+    (fetchpatch {
+      name = "remove-test-askpass-path-workaround.patch";
+      url = "https://github.com/Mrmaxmeier/gitbutler/commit/34bcde7db1fa44b801428535ed4c60881d4fc4e1.patch";
+      hash = "sha256-BjFSkkCdS0HxqeJNA/RmuIVzkfTZZ/kBhMDM+TwCwp4=";
+    })
+  ];
 
-  # Let Tauri know what version we're building
-  #
-  # Remove references to non-existent workspaces in `gix` crates
-  #
-  # Deactivate the built-in updater
+  # Let Tauri know what version we're building and deactivate the built-in updater
+  # Note: .bundle.externalBin doesn't include `"but"` at the moment
+  #       as that'd require more build adjustments
   postPatch = ''
     tauriConfRelease="crates/gitbutler-tauri/tauri.conf.release.json"
-    jq '.version = "${finalAttrs.version}" | .bundle.createUpdaterArtifacts = false' "$tauriConfRelease" | sponge "$tauriConfRelease"
-
-    tomlq -ti 'del(.lints) | del(.workspace.lints)' "$cargoDepsCopy"/gix*/Cargo.toml
+    jq '.
+        | (.version = "${finalAttrs.version}")
+        | (.bundle.createUpdaterArtifacts = false)
+        | (.bundle.externalBin = ["gitbutler-git-setsid", "gitbutler-git-askpass"])
+      ' "$tauriConfRelease" | sponge "$tauriConfRelease"
 
     substituteInPlace apps/desktop/src/lib/backend/tauri.ts \
-      --replace-fail 'checkUpdate = check;' 'checkUpdate = () => null;'
+      --replace-fail 'checkUpdate = tauriCheck;' 'checkUpdate = () => null;'
   '';
 
-  cargoHash = "sha256-H8YR+euwMGiGckURAWJIE9fOcu/ddJ6ENcnA1gHD9B8=";
+  cargoHash = "sha256-jJ8fUBv9M9aZYSgymh/FeyLOT4h4cynqi/4fnuAbIDQ=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     fetcherVersion = 2;
-    hash = "sha256-I55RNWP6csT08SBIFEyUp9JTC5EzQXjKIPPSxkSpg7Y=";
+    hash = "sha256-R1EYyMy0oVX9G6GYrjIsWx7J9vfkdM4fLlydteVsi7E=";
   };
 
   nativeBuildInputs = [
@@ -85,7 +95,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pnpm
     turbo
     wrapGAppsHook4
-    yq # For `tomlq`
+    dart-sass
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin makeBinaryWrapper;
 
@@ -106,8 +116,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeCheckInputs = [ git ];
 
-  # `gitbutler-git`'s checks do not support release mode
-  checkType = "debug";
   cargoTestFlags = [
     "--workspace"
   ]
@@ -118,12 +126,26 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "but-workspace"
     # Fails due to the issues above and below
     "but-hunk-dependency"
-    # Errors with "Lazy instance has previously been poisoned"
-    "gitbutler-branch-actions"
-    "gitbutler-stack"
     # `Expecting driver to be located at "../../target/debug/gitbutler-cli" - we also assume a certain crate location`
     # We're not (usually) building in debug mode and always have a different target directory, so...
+    "gitbutler-branch-actions"
+    "gitbutler-stack"
     "gitbutler-edit-mode"
+    "but-cherry-apply"
+    "but-worktrees"
+    # tui::get_text::tests::git_editor_takes_precedence
+    "but"
+    # thread 'hooks::pre_push_hook_failure' (38982) panicked at crates/gitbutler-repo/tests/hooks.rs:83:18:
+    # success: Text file busy (os error 26)
+    "gitbutler-repo"
+  ]
+  ++ [
+    # These tests try connecting to a local address (192.0.2.1) and expect the
+    # connection to fail in a certain way. When run on macOS with a network
+    # sandbox (?) these tests fail while preparing the socket.
+    # https://github.com/NixOS/nixpkgs/pull/473706#issuecomment-3734337124
+    "--"
+    "--skip=test_is_network_error"
   ];
 
   env = {
@@ -135,19 +157,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # `fetchPnpmDeps` and `pnpmConfigHook` use a specific version of pnpm, not upstream's
     COREPACK_ENABLE_STRICT = 0;
 
-    # We depend on nightly features
-    RUSTC_BOOTSTRAP = 1;
-
-    # We also need to have `tracing` support in `tokio` for `console-subscriber`
+    # task tracing requires Tokio to be built with RUSTFLAGS="--cfg tokio_unstable"!
     RUSTFLAGS = "--cfg tokio_unstable";
 
     TUBRO_BINARY_PATH = lib.getExe turbo;
+    TURBO_TELEMETRY_DISABLED = 1;
 
     OPENSSL_NO_VENDOR = true;
     LIBGIT2_NO_VENDOR = 1;
   };
 
   preBuild = ''
+    # force the sass npm dependency to use our own sass binary instead of the bundled one
+    substituteInPlace node_modules/.pnpm/sass-embedded@*/node_modules/sass-embedded/dist/lib/src/compiler-path.js \
+      --replace-fail 'compilerCommand = (() => {' 'compilerCommand = (() => { return ["${lib.getExe dart-sass}"];'
+
     turbo run --filter @gitbutler/svelte-comment-injector build
     pnpm build:desktop -- --mode production
   '';
