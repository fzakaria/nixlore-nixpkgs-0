From: "Mrmaxmeier" <Mrmaxmeier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitbutler: 0.18.3 -> 0.18.8
Date: Tue, 23 Dec 2025 23:37:06 +0000
Message-ID: <473706.patch.723510689ed7@nixpkgs.nixlore.dev>
In-Reply-To: <473706@nixpkgs.nixlore.dev>
References: <473706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473706/commits/723510689ed7212073609bd5463ce5ee99b84543
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gi/gitbutler/gix-from-crates-io.patch     | 5468 ++++++++++++-----
 pkgs/by-name/gi/gitbutler/package.nix         |   52 +-
 2 files changed, 4021 insertions(+), 1499 deletions(-)

diff --git a/pkgs/by-name/gi/gitbutler/gix-from-crates-io.patch b/pkgs/by-name/gi/gitbutler/gix-from-crates-io.patch
index 28118fdc3eef..4f6d7d92a4d0 100644
--- a/pkgs/by-name/gi/gitbutler/gix-from-crates-io.patch
+++ b/pkgs/by-name/gi/gitbutler/gix-from-crates-io.patch
@@ -1,8 +1,17 @@
 diff --git a/Cargo.lock b/Cargo.lock
-index 6ee5075ea..291e43241 100644
+index 8d2058cf7..25899ae3b 100644
 --- a/Cargo.lock
 +++ b/Cargo.lock
-@@ -157,9 +157,9 @@ dependencies = [
+@@ -34,7 +34,7 @@ version = "0.7.8"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "891477e0c6a8957309ee5c45a6368af3ae14bb510732d2684ffa19af310920f9"
+ dependencies = [
+- "getrandom 0.2.16",
++ "getrandom 0.2.17",
+  "once_cell",
+  "version_check",
+ ]
+@@ -145,9 +145,9 @@ dependencies = [
  
  [[package]]
  name = "anstyle-svg"
@@ -14,7 +23,7 @@ index 6ee5075ea..291e43241 100644
  dependencies = [
   "anstyle",
   "anstyle-lossy",
-@@ -203,11 +203,11 @@ dependencies = [
+@@ -191,11 +191,11 @@ dependencies = [
   "clipboard-win",
   "image",
   "log",
@@ -28,11 +37,51 @@ index 6ee5075ea..291e43241 100644
   "parking_lot",
   "percent-encoding",
   "windows-sys 0.60.2",
-@@ -299,16 +299,16 @@ dependencies = [
+@@ -205,9 +205,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "arc-swap"
+-version = "1.8.0"
++version = "1.8.1"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "51d03449bb8ca2cc2ef70869af31463d1ae5ccc8fa3e334b307203fbf815207e"
++checksum = "9ded5f9a03ac8f24d1b8a25101ee812cd32cdc8c50a4c50237de2c4915850e73"
+ dependencies = [
+  "rustversion",
+ ]
+@@ -218,27 +218,6 @@ version = "0.7.6"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "7c02d123df017efcdfbd739ef81735b36c5ba83ec3c59c80a9d7ecc718f92e50"
+ 
+-[[package]]
+-name = "ashpd"
+-version = "0.11.0"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "6cbdf310d77fd3aaee6ea2093db7011dc2d35d2eb3481e5607f1f8d942ed99df"
+-dependencies = [
+- "enumflags2",
+- "futures-channel",
+- "futures-util",
+- "rand 0.9.2",
+- "raw-window-handle",
+- "serde",
+- "serde_repr",
+- "tokio",
+- "url",
+- "wayland-backend",
+- "wayland-client",
+- "wayland-protocols",
+- "zbus 5.12.0",
+-]
+-
+ [[package]]
+ name = "async-broadcast"
+ version = "0.7.2"
+@@ -290,16 +269,16 @@ dependencies = [
   "futures-lite",
   "parking",
   "polling",
-- "rustix 1.1.2",
+- "rustix 1.1.3",
 + "rustix",
   "slab",
   "windows-sys 0.61.2",
@@ -48,16 +97,16 @@ index 6ee5075ea..291e43241 100644
  dependencies = [
   "event-listener",
   "event-listener-strategy",
-@@ -329,7 +329,7 @@ dependencies = [
-  "eventsource-stream",
-  "futures",
-  "rand 0.9.2",
-- "reqwest 0.12.24",
-+ "reqwest 0.12.27",
-  "reqwest-eventsource",
-  "secrecy",
+@@ -326,7 +305,7 @@ dependencies = [
   "serde",
-@@ -345,9 +345,9 @@ dependencies = [
+  "serde_json",
+  "serde_urlencoded",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "tokio",
+  "tokio-stream",
+  "tokio-util",
+@@ -336,13 +315,13 @@ dependencies = [
  
  [[package]]
  name = "async-openai-macros"
@@ -69,37 +118,102 @@ index 6ee5075ea..291e43241 100644
  dependencies = [
   "proc-macro2",
   "quote",
-@@ -369,7 +369,7 @@ dependencies = [
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -360,7 +339,7 @@ dependencies = [
   "cfg-if",
   "event-listener",
   "futures-lite",
-- "rustix 1.1.2",
+- "rustix 1.1.3",
 + "rustix",
  ]
  
  [[package]]
-@@ -395,7 +395,7 @@ dependencies = [
+@@ -371,7 +350,7 @@ checksum = "3b43422f69d8ff38f95f1b2bb76517c91589a924d1559a0e935d7c8ce0274c11"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -386,7 +365,7 @@ dependencies = [
   "cfg-if",
   "futures-core",
   "futures-io",
-- "rustix 1.1.2",
+- "rustix 1.1.3",
 + "rustix",
   "signal-hook-registry",
   "slab",
   "windows-sys 0.61.2",
-@@ -455,9 +455,9 @@ checksum = "c08606f8c3cbf4ce6ec8e28fb0014a2c086708fe954eaa885384a6165172e7e8"
+@@ -411,7 +390,7 @@ checksum = "c7c24de15d275a1ecfd47a380fb4d5ec9bfe0933f309ed5e705b775596a3574d"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -428,7 +407,7 @@ checksum = "9035ad2d096bed7955a320ee7e2230574d28fd3c3a0f186cbea1ff3c7eed5dbb"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
  
  [[package]]
- name = "axum"
--version = "0.8.7"
-+version = "0.8.8"
+@@ -468,9 +447,9 @@ checksum = "c08606f8c3cbf4ce6ec8e28fb0014a2c086708fe954eaa885384a6165172e7e8"
+ 
+ [[package]]
+ name = "aws-lc-rs"
+-version = "1.15.2"
++version = "1.15.4"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "5b098575ebe77cb6d14fc7f32749631a6e44edbef6b796f89b020e99ba20d425"
-+checksum = "8b52af3cb4058c895d37317bb27508dccc8e5f2d39454016b297bf4a400597b8"
+-checksum = "6a88aab2464f1f25453baa7a07c84c5b7684e274054ba06817f382357f77a288"
++checksum = "7b7b6141e96a8c160799cc2d5adecd5cbbe5054cb8c7c4af53da0f83bb7ad256"
  dependencies = [
-  "axum-core",
-  "base64 0.22.1",
-@@ -600,22 +600,13 @@ dependencies = [
+  "aws-lc-sys",
+  "zeroize",
+@@ -478,9 +457,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "aws-lc-sys"
+-version = "0.35.0"
++version = "0.37.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "b45afffdee1e7c9126814751f88dddc747f41d91da16c9551a0f1e8a11e788a1"
++checksum = "5c34dda4df7017c8db52132f0f8a2e0f8161649d15723ed63fc00c82d0f2081a"
+ dependencies = [
+  "cc",
+  "cmake",
+@@ -526,9 +505,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "axum-core"
+-version = "0.5.5"
++version = "0.5.6"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "59446ce19cd142f8833f856eb31f3eb097812d1479ab224f54d72428ca21ea22"
++checksum = "08c78f31d7b1291f7ee735c1c6780ccde7785daae9a9206026862dab7d8792d1"
+ dependencies = [
+  "bytes",
+  "futures-core",
+@@ -550,7 +529,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "b62ddb9cb1ec0a098ad4bbf9344d0713fa193ae1a80af55febcff2627b6a00c1"
+ dependencies = [
+  "futures-core",
+- "getrandom 0.2.16",
++ "getrandom 0.2.17",
+  "instant",
+  "pin-project-lite",
+  "rand 0.8.5",
+@@ -635,22 +614,13 @@ dependencies = [
   "generic-array",
  ]
  
@@ -123,7 +237,16 @@ index 6ee5075ea..291e43241 100644
  ]
  
  [[package]]
-@@ -697,9 +688,9 @@ dependencies = [
+@@ -695,7 +665,7 @@ dependencies = [
+  "proc-macro-crate 3.4.0",
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -732,9 +702,9 @@ dependencies = [
  
  [[package]]
  name = "bumpalo"
@@ -135,61 +258,139 @@ index 6ee5075ea..291e43241 100644
  
  [[package]]
  name = "but"
-@@ -795,7 +786,7 @@ dependencies = [
-  "gitbutler-stack",
+@@ -797,7 +767,7 @@ dependencies = [
+  "posthog-rs",
+  "regex",
+  "rmcp",
+- "schemars 1.2.0",
++ "schemars 1.2.1",
+  "self_cell",
+  "serde",
+  "serde_json",
+@@ -840,7 +810,7 @@ dependencies = [
   "gix",
   "itertools",
-- "reqwest 0.12.24",
-+ "reqwest 0.12.27",
   "rmcp",
-  "schemars 1.1.0",
+- "schemars 1.2.0",
++ "schemars 1.2.1",
   "serde",
-@@ -975,7 +966,7 @@ dependencies = [
-  "parking_lot",
+  "serde-error",
+  "serde_json",
+@@ -901,7 +871,7 @@ dependencies = [
+  "insta",
+  "itertools",
+  "open",
+- "schemars 1.2.0",
++ "schemars 1.2.1",
+  "serde",
+  "serde-error",
+  "serde_json",
+@@ -918,7 +888,7 @@ version = "0.0.0"
+ dependencies = [
+  "convert_case 0.10.0",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -933,7 +903,7 @@ dependencies = [
+  "chrono",
+  "gitbutler-project",
+  "gix",
+- "schemars 1.2.0",
++ "schemars 1.2.1",
+  "serde",
+  "serde_json",
+  "uuid",
+@@ -1020,7 +990,7 @@ dependencies = [
+  "rand 0.9.2",
   "serde",
   "serde_json",
-- "toml 0.9.8",
-+ "toml 0.9.10+spec-1.1.0",
+- "toml 0.9.10+spec-1.1.0",
++ "toml 0.9.11+spec-1.1.0",
   "tracing",
   "ts-rs",
-  "uuid",
-@@ -1089,7 +1080,7 @@ dependencies = [
+  "unicode-segmentation",
+@@ -1134,7 +1104,7 @@ dependencies = [
   "anyhow",
   "gix",
   "serde",
-- "toml 0.9.8",
-+ "toml 0.9.10+spec-1.1.0",
+- "toml 0.9.10+spec-1.1.0",
++ "toml 0.9.11+spec-1.1.0",
   "walkdir",
  ]
  
-@@ -1122,7 +1113,7 @@ dependencies = [
-  "gitbutler-user",
-  "http 1.4.0",
-  "octorust",
-- "reqwest 0.12.24",
-+ "reqwest 0.12.27",
+@@ -1259,7 +1229,7 @@ dependencies = [
+  "futures",
+  "gix",
+  "reqwest 0.12.28",
+- "schemars 1.2.0",
++ "schemars 1.2.1",
   "serde",
   "serde_json",
- ]
-@@ -1205,7 +1196,7 @@ dependencies = [
-  "itertools",
+  "strum",
+@@ -1287,7 +1257,7 @@ dependencies = [
   "md5",
   "serde",
-- "toml 0.9.8",
-+ "toml 0.9.10+spec-1.1.0",
+  "snapbox",
+- "toml 0.9.10+spec-1.1.0",
++ "toml 0.9.11+spec-1.1.0",
   "tracing",
  ]
  
-@@ -1256,7 +1247,7 @@ dependencies = [
+@@ -1338,7 +1308,7 @@ dependencies = [
   "petgraph",
   "serde",
   "tempfile",
-- "toml 0.9.8",
-+ "toml 0.9.10+spec-1.1.0",
+- "toml 0.9.10+spec-1.1.0",
++ "toml 0.9.11+spec-1.1.0",
   "tracing",
  ]
  
-@@ -1598,9 +1589,9 @@ dependencies = [
+@@ -1512,7 +1482,7 @@ dependencies = [
+  "gitbutler-stack",
+  "gix",
+  "ollama-rs",
+- "schemars 1.2.0",
++ "schemars 1.2.1",
+  "serde",
+  "serde-error",
+  "serde_json",
+@@ -1601,7 +1571,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "8c6d47a4e2961fb8721bcfc54feae6455f2f64e7054f9bc67e875f0e77f4c58d"
+ dependencies = [
+  "rust_decimal",
+- "schemars 1.2.0",
++ "schemars 1.2.1",
+  "serde",
+  "utf8-width",
+ ]
+@@ -1630,9 +1600,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "bytemuck"
+-version = "1.24.0"
++version = "1.25.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "1fbdf580320f38b612e485521afda1ee26d10cc9884efaaa750d383e13e3c5f4"
++checksum = "c8efb64bd706a16a1bdde310ae86b351e4d21550d98d056f22f8a7f7a2183fec"
+ 
+ [[package]]
+ name = "byteorder"
+@@ -1648,9 +1618,9 @@ checksum = "8f1fe948ff07f4bd06c30984e69f5b4899c516a3ef74f34df92a2df2ab535495"
+ 
+ [[package]]
+ name = "bytes"
+-version = "1.11.0"
++version = "1.11.1"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "b35204fbdc0b3f4446b89fc1ac2cf84a8a68971995d0bf2e925ec7cd960f9cb3"
++checksum = "1e748733b7cbc798e1434b6ac524f0c1ff2ab456fe201501e6497c8417a4fc33"
+ dependencies = [
+  "serde",
+ ]
+@@ -1691,9 +1661,9 @@ dependencies = [
  
  [[package]]
  name = "camino"
@@ -201,65 +402,200 @@ index 6ee5075ea..291e43241 100644
  dependencies = [
   "serde_core",
  ]
-@@ -1635,7 +1626,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -1718,7 +1688,7 @@ dependencies = [
+  "semver",
+  "serde",
+  "serde_json",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+ ]
+ 
+ [[package]]
+@@ -1728,7 +1698,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "374b7c592d9c00c1f4972ea58390ac6b18cbb6ab79011f3bdc90a0b82ca06b77"
  dependencies = [
   "serde",
-- "toml 0.9.8",
-+ "toml 0.9.10+spec-1.1.0",
+- "toml 0.9.10+spec-1.1.0",
++ "toml 0.9.11+spec-1.1.0",
  ]
  
  [[package]]
-@@ -1649,9 +1640,9 @@ dependencies = [
+@@ -1742,9 +1712,9 @@ dependencies = [
  
  [[package]]
  name = "cc"
 -version = "1.2.48"
-+version = "1.2.50"
++version = "1.2.55"
  source = "registry+https://github.com/rust-lang/crates.io-index"
 -checksum = "c481bdbf0ed3b892f6f806287d72acd515b352a4ec27a208489b8c1bc839633a"
-+checksum = "9f50d563227a1c37cc0a263f64eca3334388c01c5e4c4861a9def205c614383c"
++checksum = "47b26a0954ae34af09b50f0de26458fa95369a0d478d8236d3f93082b219bd29"
  dependencies = [
   "find-msvc-tools",
   "jobserver",
-@@ -1758,9 +1749,9 @@ dependencies = [
+@@ -1804,9 +1774,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "chrono"
+-version = "0.4.42"
++version = "0.4.43"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "145052bdd345b87320e369255277e3fb5152762ad123a901ef5c262dd38fe8d2"
++checksum = "fac4744fb15ae8337dc853fee7fb3f4e48c0fbaa23d0afe49c447b4fab126118"
+ dependencies = [
+  "iana-time-zone",
+  "js-sys",
+@@ -1828,9 +1798,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "clap"
+-version = "4.5.54"
++version = "4.5.56"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "c6e6ff9dcd79cff5cd969a17a545d79e84ab086e444102a591e288a8aa3ce394"
++checksum = "a75ca66430e33a14957acc24c5077b503e7d374151b2b4b3a10c83b4ceb4be0e"
+ dependencies = [
+  "clap_builder",
+  "clap_derive",
+@@ -1838,9 +1808,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "clap_builder"
+-version = "4.5.54"
++version = "4.5.56"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "fa42cf4d2b7a41bc8f663a7cab4031ebafa1bf3875705bfaf8466dc60ab52c00"
++checksum = "793207c7fa6300a0608d1080b858e5fdbe713cdc1c8db9fb17777d8a13e63df0"
+ dependencies = [
+  "anstream",
+  "anstyle",
+@@ -1851,32 +1821,32 @@ dependencies = [
  
  [[package]]
  name = "clap_complete"
--version = "4.5.61"
-+version = "4.5.62"
+-version = "4.5.64"
++version = "4.5.65"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "39615915e2ece2550c0149addac32fb5bd312c657f43845bb9088cb9c8a7c992"
-+checksum = "004eef6b14ce34759aa7de4aea3217e368f463f46a3ed3764ca4b5a4404003b4"
+-checksum = "4c0da80818b2d95eca9aa614a30783e42f62bf5fdfee24e68cfb960b071ba8d1"
++checksum = "430b4dc2b5e3861848de79627b2bedc9f3342c7da5173a14eaa5d0f8dc18ae5d"
  dependencies = [
   "clap",
  ]
-@@ -2000,6 +1991,24 @@ dependencies = [
-  "url",
+ 
+ [[package]]
+ name = "clap_derive"
+-version = "4.5.49"
++version = "4.5.55"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "2a0b5487afeab2deb2ff4e03a807ad1a03ac532ff5a2cee5d86884440c7f7671"
++checksum = "a92793da1a46a5f2a02a6f4c46c6496b28c43638adea8306fcb0caa1634f24e5"
+ dependencies = [
+  "anstyle",
+  "heck 0.5.0",
+  "proc-macro2",
+  "pulldown-cmark",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+ name = "clap_lex"
+-version = "0.7.6"
++version = "0.7.7"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "a1d728cc89cf3aee9ff92b05e62b19ee65a02b5702cff7d5a377e32c6ae29d8d"
++checksum = "c3e64b0cc0439b12df2fa678eae89a1c56a529fd067a9115f7827f1fffd22b32"
+ 
+ [[package]]
+ name = "cli-prompts"
+@@ -1948,11 +1918,11 @@ checksum = "b05b61dc5112cbb17e4b6cd61790d9845d13888356391624cbe7e41efeac1e75"
+ 
+ [[package]]
+ name = "colored"
+-version = "3.0.0"
++version = "3.1.1"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "fde0e0ec90c9dfb3b4b1a0891a7dcd0e2bffde2f7efed5fe7c9bb00e5bfb915e"
++checksum = "faf9468729b8cbcea668e36183cb69d317348c2e08e994829fb56ebfdfbaac34"
+ dependencies = [
+- "windows-sys 0.59.0",
++ "windows-sys 0.61.2",
+ ]
+ 
+ [[package]]
+@@ -2053,7 +2023,7 @@ version = "0.1.16"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "f9d839f2a20b0aee515dc581a6172f2321f96cab76c1a38a4c584a194955390e"
+ dependencies = [
+- "getrandom 0.2.16",
++ "getrandom 0.2.17",
+  "once_cell",
+  "tiny-keccak",
+ ]
+@@ -2318,7 +2288,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "13b588ba4ac1a99f7f2964d24b3d896ddc6bf847ee3855dbd4366f058cfcd331"
+ dependencies = [
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -2328,7 +2298,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "32a2785755761f3ddc1492979ce1e48d2c00d09311c39e4466429188f3dd6501"
+ dependencies = [
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -2340,7 +2310,7 @@ dependencies = [
+  "curl-sys",
+  "libc",
+  "schannel",
+- "socket2 0.6.1",
++ "socket2 0.6.2",
+  "windows-sys 0.59.0",
+ ]
+ 
+@@ -2389,7 +2359,7 @@ dependencies = [
+  "proc-macro2",
+  "quote",
+  "strsim",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -2403,7 +2373,7 @@ dependencies = [
+  "proc-macro2",
+  "quote",
+  "strsim",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -2414,7 +2384,7 @@ checksum = "fc34b93ccb385b40dc71c6fceac4b2ad23662c7eeb248cf10d529b7e055b6ead"
+ dependencies = [
+  "darling_core 0.20.11",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -2425,7 +2395,7 @@ checksum = "d38308df82d1080de0afee5d069fa14b0326a88c14f15c5ccda35b4a6c414c81"
+ dependencies = [
+  "darling_core 0.21.3",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
  ]
  
-+[[package]]
-+name = "cookie_store"
-+version = "0.22.0"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "3fc4bff745c9b4c7fb1e97b25d13153da2bc7796260141df62378998d070207f"
-+dependencies = [
-+ "cookie",
-+ "document-features",
-+ "idna",
-+ "log",
-+ "publicsuffix",
-+ "serde",
-+ "serde_derive",
-+ "serde_json",
-+ "time",
-+ "url",
-+]
-+
  [[package]]
- name = "core-foundation"
- version = "0.9.4"
-@@ -2309,9 +2318,9 @@ checksum = "be1e0bca6c3637f992fc1cc7cbc52a78c1ef6db076dbf1059c4323d6a2048376"
+@@ -2456,9 +2426,9 @@ checksum = "be1e0bca6c3637f992fc1cc7cbc52a78c1ef6db076dbf1059c4323d6a2048376"
  
  [[package]]
  name = "dbus"
@@ -271,7 +607,40 @@ index 6ee5075ea..291e43241 100644
  dependencies = [
   "libc",
   "libdbus-sys",
-@@ -2403,18 +2412,18 @@ dependencies = [
+@@ -2501,7 +2471,7 @@ checksum = "1e567bd82dcff979e4b03460c307b3cdc9e96fde3d73bed1496d2bc75d9dd62a"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -2522,7 +2492,7 @@ dependencies = [
+  "darling 0.20.11",
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -2532,7 +2502,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "ab63b0e2bf4d5928aff72e83a7dace85d7bba5fe12dcc3c5a572d78caffd3f3c"
+ dependencies = [
+  "derive_builder_core",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -2545,14 +2515,14 @@ dependencies = [
+  "proc-macro2",
+  "quote",
+  "rustc_version",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
  
  [[package]]
  name = "deser-hjson"
@@ -283,30 +652,7 @@ index 6ee5075ea..291e43241 100644
  dependencies = [
   "serde",
  ]
- 
- [[package]]
- name = "diesel"
--version = "2.3.4"
-+version = "2.3.5"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "0c415189028b232660655e4893e8bc25ca7aee8e96888db66d9edb400535456a"
-+checksum = "e130c806dccc85428c564f2dc5a96e05b6615a27c9a28776bd7761a9af4bb552"
- dependencies = [
-  "chrono",
-  "diesel_derives",
-@@ -2426,9 +2435,9 @@ dependencies = [
- 
- [[package]]
- name = "diesel_derives"
--version = "2.3.5"
-+version = "2.3.6"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "8587cbca3c929fb198e7950d761d31ca72b80aa6e07c1b7bec5879d187720436"
-+checksum = "c30b2969f923fa1f73744b92bb7df60b858df8832742d9a3aceb79236c0be1d2"
- dependencies = [
-  "diesel_table_macro_syntax",
-  "dsl_auto_type",
-@@ -2558,9 +2567,9 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -2649,9 +2619,9 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "89a09f22a6c6069a18470eb92d2298acf25463f14256d24778e1230d789a2aec"
  dependencies = [
   "bitflags 2.10.0",
@@ -318,7 +664,22 @@ index 6ee5075ea..291e43241 100644
  ]
  
  [[package]]
-@@ -2585,9 +2594,9 @@ dependencies = [
+@@ -2662,23 +2632,14 @@ checksum = "97369cbbc041bc366949bc74d34658d6cda5621039731c6310521892a3a20ae0"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
+-]
+-
+-[[package]]
+-name = "dlib"
+-version = "0.5.2"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "330c60081dcc4c72131f8eb70510f1ac07223e5d4163db481a04a0befcffa412"
+-dependencies = [
+- "libloading 0.8.9",
++ "syn 2.0.114",
+ ]
  
  [[package]]
  name = "dlopen2"
@@ -330,7 +691,7 @@ index 6ee5075ea..291e43241 100644
  dependencies = [
   "dlopen2_derive",
   "libc",
-@@ -2597,9 +2606,9 @@ dependencies = [
+@@ -2688,13 +2649,13 @@ dependencies = [
  
  [[package]]
  name = "dlopen2_derive"
@@ -342,16 +703,33 @@ index 6ee5075ea..291e43241 100644
  dependencies = [
   "proc-macro2",
   "quote",
-@@ -2701,7 +2710,7 @@ dependencies = [
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -2732,9 +2693,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "dtoa"
+-version = "1.0.10"
++version = "1.0.11"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "d6add3b8cff394282be81f3fc1a0605db594ed69890078ca6e2cab1c408bcf04"
++checksum = "4c3cf4824e2d5f025c7b531afcb2325364084a16806f6d47fbc1f5fbd9960590"
+ 
+ [[package]]
+ name = "dtoa-short"
+@@ -2772,7 +2733,7 @@ dependencies = [
   "cc",
   "memchr",
   "rustc_version",
-- "toml 0.9.8",
-+ "toml 0.9.10+spec-1.1.0",
+- "toml 0.9.10+spec-1.1.0",
++ "toml 0.9.11+spec-1.1.0",
   "vswhom",
   "winreg 0.55.0",
  ]
-@@ -2729,9 +2738,9 @@ dependencies = [
+@@ -2800,9 +2761,9 @@ dependencies = [
  
  [[package]]
  name = "endi"
@@ -363,52 +741,156 @@ index 6ee5075ea..291e43241 100644
  
  [[package]]
  name = "enumflags2"
-@@ -2902,14 +2911,6 @@ dependencies = [
-  "windows-sys 0.60.2",
+@@ -2822,7 +2783,7 @@ checksum = "67c78a4d8fdf9953a5c9d458f9efe940fd97a0cab0941c075a813ac594733827"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
  ]
  
--[[package]]
--name = "file-id"
--version = "0.2.3"
--source = "git+https://github.com/notify-rs/notify?rev=978fe719b066a8ce76b9a9d346546b1569eecfb6#978fe719b066a8ce76b9a9d346546b1569eecfb6"
--dependencies = [
+ [[package]]
+@@ -2945,7 +2906,7 @@ checksum = "a0aca10fb742cb43f9e7bb8467c91aa9bcb8e3ffbc6a6f7389bb93ffc920577d"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -2985,31 +2946,22 @@ dependencies = [
+  "windows-sys 0.60.2",
+ ]
+ 
+-[[package]]
+-name = "file-id"
+-version = "0.2.3"
+-source = "git+https://github.com/notify-rs/notify?rev=978fe719b066a8ce76b9a9d346546b1569eecfb6#978fe719b066a8ce76b9a9d346546b1569eecfb6"
+-dependencies = [
 - "windows-sys 0.60.2",
 -]
 -
  [[package]]
  name = "filetime"
- version = "0.2.26"
-@@ -3292,7 +3293,7 @@ version = "1.1.0"
+-version = "0.2.26"
++version = "0.2.27"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "bc0505cd1b6fa6580283f6bdf70a73fcf4aba1184038c90902b92b3dd0df63ed"
++checksum = "f98844151eee8917efc50bd9e8318cb963ae8b297431495d3f758616ea5c57db"
+ dependencies = [
+  "cfg-if",
+  "libc",
+  "libredox",
+- "windows-sys 0.60.2",
+ ]
+ 
+ [[package]]
+ name = "find-msvc-tools"
+-version = "0.1.5"
++version = "0.1.9"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "3a3076410a55c90011c298b04d0cfa770b00fa04e1e3c97d3f6c9de105a03844"
++checksum = "5baebc0774151f905a1a2cc41989300b1e6fbb29aff0ceffa1064fdd3088d582"
+ 
+ [[package]]
+ name = "fixedbitset"
+@@ -3019,9 +2971,9 @@ checksum = "1d674e81391d1e1ab681a28d99df07927c6d4aa5b027d7da16ba32d1d21ecd99"
+ 
+ [[package]]
+ name = "flate2"
+-version = "1.1.5"
++version = "1.1.9"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "bfe33edd8e85a12a67454e37f8c75e730830d83e313556ab9ebf9ee7fbeb3bfb"
++checksum = "843fba2746e448b37e26a819579957415c8cef339bf08564fe8b7ddbd959573c"
+ dependencies = [
+  "crc32fast",
+  "miniz_oxide",
+@@ -3084,7 +3036,7 @@ checksum = "1a5c6c585bc94aaf2c7b51dd4c2ba22680844aba4c687be581871a6f518c5742"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -3218,7 +3170,7 @@ checksum = "162ee34ebcb7c64a8abebc059ce0fee27c2262618d7b60ed8faf72fef13c3650"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -3390,7 +3342,7 @@ version = "1.1.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "1bd49230192a3797a9a4d6abe9b3eed6f7fa4c8a8a4947977c6f80025f92cbd8"
  dependencies = [
-- "rustix 1.1.2",
+- "rustix 1.1.3",
 + "rustix",
   "windows-link 0.2.1",
  ]
  
-@@ -3398,9 +3399,9 @@ dependencies = [
+@@ -3407,9 +3359,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "getrandom"
+-version = "0.2.16"
++version = "0.2.17"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "335ff9f135e4384c8150d6f27c6daed433577f86b4750418338c01a1a2528592"
++checksum = "ff2abc00be7fca6ebc474524697ae276ad847ad0a6b3faa4bcb027e9a4614ad0"
+ dependencies = [
+  "cfg-if",
+  "js-sys",
+@@ -3441,7 +3393,7 @@ dependencies = [
+  "proc-macro-error2",
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -3490,21 +3442,21 @@ checksum = "8df306e4dfc91752e89b74c88ee876c8518890600f82255254828f9192dd003c"
+ dependencies = [
+  "getset",
+  "nom 8.0.0",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "url",
+ ]
  
  [[package]]
  name = "git2"
--version = "0.20.2"
-+version = "0.20.3"
+-version = "0.20.3"
++version = "0.20.4"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "2deb07a133b1520dc1a5690e9bd08950108873d7ed5de38dcc74d3b5ebffa110"
-+checksum = "3e2b37e2f62729cdada11f0e6b3b6fe383c69c29fc619e391223e12856af308c"
+-checksum = "3e2b37e2f62729cdada11f0e6b3b6fe383c69c29fc619e391223e12856af308c"
++checksum = "7b88256088d75a56f8ecfa070513a775dd9107f6530ef14919dac831af9cfe2b"
  dependencies = [
   "bitflags 2.10.0",
   "libc",
-@@ -3418,7 +3419,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "587d0dd757ea38f8a7b4761026162f6b9ab39e2cc7eba386852371841f5fe69b"
- dependencies = [
-  "git2",
-- "gix-path 0.10.22 (registry+https://github.com/rust-lang/crates.io-index)",
-+ "gix-path",
+  "libgit2-sys",
+  "log",
+- "openssl-probe",
++ "openssl-probe 0.1.6",
+  "openssl-sys",
+  "url",
+ ]
+@@ -3519,7 +3471,7 @@ dependencies = [
+  "gix-path 0.10.22",
   "log",
   "shellexpand",
-  "thiserror 2.0.17",
-@@ -3601,7 +3602,7 @@ name = "gitbutler-git"
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+ ]
+ 
+ [[package]]
+@@ -3677,7 +3629,7 @@ name = "gitbutler-git"
  version = "0.0.0"
  dependencies = [
   "anyhow",
@@ -417,7 +899,16 @@ index 6ee5075ea..291e43241 100644
   "futures",
   "gix",
   "nix 0.30.1",
-@@ -3634,7 +3635,7 @@ name = "gitbutler-notify-debouncer"
+@@ -3685,7 +3637,7 @@ dependencies = [
+  "serde",
+  "snapbox",
+  "sysinfo",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "tokio",
+  "tracing",
+  "windows 0.62.2",
+@@ -3696,7 +3648,7 @@ name = "gitbutler-notify-debouncer"
  version = "0.0.0"
  dependencies = [
   "deser-hjson",
@@ -426,994 +917,1075 @@ index 6ee5075ea..291e43241 100644
   "gitbutler-notify-debouncer",
   "mock_instant",
   "notify",
-@@ -3661,7 +3662,7 @@ dependencies = [
+@@ -3723,7 +3675,7 @@ dependencies = [
   "gitbutler-stack",
   "gitbutler-testsupport",
   "serde",
-- "toml 0.9.8",
-+ "toml 0.9.10+spec-1.1.0",
+- "toml 0.9.10+spec-1.1.0",
++ "toml 0.9.11+spec-1.1.0",
   "tracing",
   "uuid",
  ]
-@@ -3689,7 +3690,7 @@ dependencies = [
+@@ -3750,7 +3702,7 @@ dependencies = [
   "serde",
   "strum",
   "tempfile",
-- "toml 0.9.8",
-+ "toml 0.9.10+spec-1.1.0",
+- "toml 0.9.10+spec-1.1.0",
++ "toml 0.9.11+spec-1.1.0",
   "tracing",
  ]
  
-@@ -3764,7 +3765,7 @@ dependencies = [
+@@ -3786,7 +3738,7 @@ dependencies = [
+  "git2",
+  "gix",
+  "serde",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+ ]
+ 
+ [[package]]
+@@ -3823,8 +3775,8 @@ dependencies = [
+  "serde",
   "serde_json",
   "tempfile",
-  "thiserror 2.0.17",
-- "toml 0.9.8",
-+ "toml 0.9.10+spec-1.1.0",
+- "thiserror 2.0.17",
+- "toml 0.9.10+spec-1.1.0",
++ "thiserror 2.0.18",
++ "toml 0.9.11+spec-1.1.0",
   "tracing",
-  "uuid",
  ]
-@@ -3817,7 +3818,7 @@ dependencies = [
+ 
+@@ -3871,7 +3823,7 @@ dependencies = [
   "itertools",
   "serde",
   "tempfile",
-- "toml 0.9.8",
-+ "toml 0.9.10+spec-1.1.0",
+- "toml 0.9.10+spec-1.1.0",
++ "toml 0.9.11+spec-1.1.0",
  ]
  
  [[package]]
-@@ -3996,54 +3997,55 @@ dependencies = [
+@@ -3970,7 +3922,7 @@ name = "gitbutler-url"
+ version = "0.0.0"
+ dependencies = [
+  "bstr",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "url",
+ ]
  
+@@ -4030,58 +3982,59 @@ dependencies = [
  [[package]]
  name = "gix"
--version = "0.75.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.76.0"
+ version = "0.78.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "0da205378175c7e08c1d9357be8e6056c541d5907c29842d025b2a732ce06d52"
++checksum = "3428a03ace494ae40308bd3df0b37e7eb7403e24389f27abdff30abf2b5adf17"
  dependencies = [
-- "gix-actor 0.36.0",
-- "gix-attributes 0.28.1",
-+ "gix-actor 0.36.1",
-+ "gix-attributes 0.29.0",
+- "gix-actor 0.38.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-attributes 0.30.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-actor",
++ "gix-attributes",
   "gix-command",
-- "gix-commitgraph 0.30.1",
-+ "gix-commitgraph 0.31.0",
+- "gix-commitgraph 0.32.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-commitgraph",
   "gix-config",
   "gix-credentials",
-- "gix-date 0.11.0",
-+ "gix-date 0.11.1",
+- "gix-date 0.13.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-date",
   "gix-diff",
   "gix-dir",
-- "gix-discover 0.43.0",
-- "gix-features 0.44.1",
-+ "gix-discover 0.44.0",
-+ "gix-features 0.45.0",
+- "gix-discover 0.46.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-error 0.0.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-features 0.46.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-discover",
++ "gix-error",
++ "gix-features",
   "gix-filter",
-- "gix-fs 0.17.0",
-- "gix-glob 0.22.1",
-- "gix-hash 0.20.1",
-- "gix-hashtable 0.10.0",
-- "gix-ignore 0.17.1",
-- "gix-index 0.43.0",
-- "gix-lock 19.0.0",
-+ "gix-fs 0.18.0",
-+ "gix-glob 0.23.0",
-+ "gix-hash 0.21.0",
-+ "gix-hashtable 0.11.0",
-+ "gix-ignore 0.18.0",
-+ "gix-index 0.44.0",
-+ "gix-lock 20.0.0",
+- "gix-fs 0.19.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-glob 0.24.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-hash 0.22.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-hashtable 0.12.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-ignore 0.19.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-index 0.46.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-lock 21.0.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-fs",
++ "gix-glob",
++ "gix-hash",
++ "gix-hashtable",
++ "gix-ignore",
++ "gix-index",
++ "gix-lock",
   "gix-mailmap",
   "gix-merge",
   "gix-negotiate",
-- "gix-object 0.52.0",
-+ "gix-object 0.53.0",
+- "gix-object 0.55.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-object",
   "gix-odb",
   "gix-pack",
-- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+ "gix-path",
+- "gix-path 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-path 0.11.0",
   "gix-pathspec",
   "gix-prompt",
   "gix-protocol",
-- "gix-ref 0.55.0",
-+ "gix-ref 0.56.0",
+- "gix-ref 0.58.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-ref",
   "gix-refspec",
   "gix-revision",
-- "gix-revwalk 0.23.0",
-+ "gix-revwalk 0.24.0",
-  "gix-sec 0.12.2",
+- "gix-revwalk 0.26.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-sec 0.13.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-revwalk",
++ "gix-sec",
   "gix-shallow",
   "gix-status",
   "gix-submodule",
-- "gix-tempfile 19.0.1",
-- "gix-trace 0.1.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+ "gix-tempfile 20.0.0",
+- "gix-tempfile 21.0.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-trace 0.1.17 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-tempfile",
 + "gix-trace",
   "gix-transport",
-- "gix-traverse 0.49.0",
-+ "gix-traverse 0.50.0",
+- "gix-traverse 0.52.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-traverse",
   "gix-url",
 - "gix-utils 0.3.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-validate 0.10.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-worktree 0.44.0",
+- "gix-validate 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-worktree 0.47.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 + "gix-utils",
-+ "gix-validate",
-+ "gix-worktree 0.45.0",
++ "gix-validate 0.11.0",
++ "gix-worktree",
   "gix-worktree-state",
   "serde",
   "smallvec",
-@@ -4058,7 +4060,7 @@ checksum = "987a51a7e66db6ef4dc030418eb2a42af6b913a79edd8670766122d8af3ba59e"
- dependencies = [
-  "bstr",
-  "gix-date 0.10.7",
-- "gix-utils 0.3.1 (registry+https://github.com/rust-lang/crates.io-index)",
-+ "gix-utils",
-  "itoa",
-  "thiserror 2.0.17",
-  "winnow 0.7.14",
-@@ -4066,12 +4068,13 @@ dependencies = [
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+ ]
  
  [[package]]
- name = "gix-actor"
--version = "0.36.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.36.1"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "636ca0d7bf8f7ad8ba84a5dda8312c8944b275be09d88b072e08f57d3e47c1e8"
+@@ -4091,22 +4044,11 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "b50ce5433eaa46187349e59089eea71b0397caa71991b2fa3e124120426d7d15"
  dependencies = [
   "bstr",
-- "gix-date 0.11.0",
-- "gix-utils 0.3.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+ "gix-date 0.11.1",
+- "gix-date 0.13.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-utils 0.3.1 (registry+https://github.com/rust-lang/crates.io-index)",
++ "gix-date",
 + "gix-utils",
   "itoa",
+- "thiserror 2.0.17",
+- "winnow 0.7.14",
+-]
+-
+-[[package]]
+-name = "gix-actor"
+-version = "0.38.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
+-dependencies = [
+- "bstr",
+- "gix-date 0.13.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-error 0.0.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
   "serde",
-  "thiserror 2.0.17",
-@@ -4086,9 +4089,9 @@ checksum = "6f50d813d5c2ce9463ba0c29eea90060df08e38ad8f34b8a192259f8bce5c078"
- dependencies = [
-  "bstr",
-  "gix-glob 0.20.1",
-- "gix-path 0.10.22 (registry+https://github.com/rust-lang/crates.io-index)",
-- "gix-quote 0.6.1 (registry+https://github.com/rust-lang/crates.io-index)",
-- "gix-trace 0.1.15 (registry+https://github.com/rust-lang/crates.io-index)",
-+ "gix-path",
-+ "gix-quote",
-+ "gix-trace",
-  "kstring",
-  "smallvec",
-  "thiserror 2.0.17",
-@@ -4097,14 +4100,15 @@ dependencies = [
++ "thiserror 2.0.18",
+  "winnow 0.7.14",
+ ]
  
- [[package]]
- name = "gix-attributes"
--version = "0.28.1"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.29.0"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "f47dabf8a50f1558c3a55d978440c7c4f22f87ac897bef03b4edbc96f6115966"
+@@ -4117,30 +4059,14 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "f868f013fee0ebb5c85fae848c34a0b9ef7438acfbaec0c82a3cdbd5eac730a0"
  dependencies = [
   "bstr",
-- "gix-glob 0.22.1",
-- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-glob 0.24.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-path 0.11.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-quote 0.6.1 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-trace 0.1.17 (registry+https://github.com/rust-lang/crates.io-index)",
+- "kstring",
+- "smallvec",
+- "thiserror 2.0.17",
+- "unicode-bom",
+-]
+-
+-[[package]]
+-name = "gix-attributes"
+-version = "0.30.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
+-dependencies = [
+- "bstr",
+- "gix-glob 0.24.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-path 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 - "gix-quote 0.6.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-trace 0.1.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+ "gix-glob 0.23.0",
-+ "gix-path",
+- "gix-trace 0.1.17 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-glob",
++ "gix-path 0.11.0",
 + "gix-quote",
 + "gix-trace",
   "kstring",
   "serde",
   "smallvec",
-@@ -4121,14 +4125,6 @@ dependencies = [
-  "thiserror 2.0.17",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "unicode-bom",
  ]
  
+@@ -4150,15 +4076,7 @@ version = "0.2.15"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "5e150161b8a75b5860521cb876b506879a3376d3adc857ec7a9d35e7c6a5e531"
+ dependencies = [
+- "thiserror 2.0.17",
+-]
+-
 -[[package]]
 -name = "gix-bitmap"
 -version = "0.2.15"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 -dependencies = [
 - "thiserror 2.0.17",
--]
--
- [[package]]
- name = "gix-chunk"
- version = "0.4.12"
-@@ -4138,23 +4134,16 @@ dependencies = [
-  "thiserror 2.0.17",
++ "thiserror 2.0.18",
  ]
  
+ [[package]]
+@@ -4167,26 +4085,19 @@ version = "0.5.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "63e516efaac951ed21115b11d5514b120c26ccb493d0c0b9ea6cc10edf4fdf44"
+ dependencies = [
+- "gix-error 0.0.0 (registry+https://github.com/rust-lang/crates.io-index)",
+-]
+-
 -[[package]]
 -name = "gix-chunk"
--version = "0.4.12"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
+-version = "0.5.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 -dependencies = [
-- "thiserror 2.0.17",
--]
--
+- "gix-error 0.0.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-error",
+ ]
+ 
  [[package]]
  name = "gix-command"
- version = "0.6.3"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
+ version = "0.7.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "095c8367c9dc4872a7706fbc39c7f34271b88b541120a4365ff0e36366f66e62"
++checksum = "745bc165b7da500acc26d24888379ae0dfd1ecabe3a47420cdcb92feefb0561d"
  dependencies = [
   "bstr",
-- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-path 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 - "gix-quote 0.6.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-trace 0.1.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+ "gix-path",
+- "gix-trace 0.1.17 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-path 0.11.0",
 + "gix-quote",
 + "gix-trace",
   "shell-words",
  ]
  
-@@ -4165,7 +4154,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "e05050fd6caa6c731fe3bd7f9485b3b520be062d3d139cb2626e052d6c127951"
- dependencies = [
-  "bstr",
-- "gix-chunk 0.4.12 (registry+https://github.com/rust-lang/crates.io-index)",
-+ "gix-chunk",
-  "gix-hash 0.18.0",
-  "memmap2",
-  "thiserror 2.0.17",
-@@ -4173,12 +4162,13 @@ dependencies = [
- 
- [[package]]
- name = "gix-commitgraph"
--version = "0.30.1"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.31.0"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "efdcba8048045baf15225daf949d597c3e6183d130245e22a7fbd27084abe63a"
+@@ -4197,21 +4108,9 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "d0dda2e4d5a61d4a16a780f61f2b7e9406ad1f8da97c35c09ef501f3fdf74de0"
  dependencies = [
   "bstr",
-- "gix-chunk 0.4.12 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-hash 0.20.1",
+- "gix-chunk 0.5.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-error 0.0.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-hash 0.22.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "memmap2",
+-]
+-
+-[[package]]
+-name = "gix-commitgraph"
+-version = "0.32.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
+-dependencies = [
+- "bstr",
+- "gix-chunk 0.5.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-error 0.0.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-hash 0.22.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 + "gix-chunk",
-+ "gix-hash 0.21.0",
++ "gix-error",
++ "gix-hash",
   "memmap2",
   "serde",
-  "thiserror 2.0.17",
-@@ -4186,15 +4176,16 @@ dependencies = [
- 
+ ]
+@@ -4219,18 +4118,19 @@ dependencies = [
  [[package]]
  name = "gix-config"
--version = "0.48.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.49.0"
+ version = "0.51.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "7f15f96a354d296b505575870c4ebe279552a67132b61223869181d11894859d"
++checksum = "9a153dd4f5789fdf242e19e3f7105f2a114df198570225976fe4a108bac9dee4"
  dependencies = [
   "bstr",
   "gix-config-value",
-- "gix-features 0.44.1",
-- "gix-glob 0.22.1",
-- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-ref 0.55.0",
-+ "gix-features 0.45.0",
-+ "gix-glob 0.23.0",
-+ "gix-path",
-+ "gix-ref 0.56.0",
-  "gix-sec 0.12.2",
+- "gix-features 0.46.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-glob 0.24.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-path 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-ref 0.58.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-sec 0.13.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-features",
++ "gix-glob",
++ "gix-path 0.11.0",
++ "gix-ref",
++ "gix-sec",
   "memchr",
   "smallvec",
-@@ -4205,29 +4196,31 @@ dependencies = [
- 
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "unicode-bom",
+  "winnow 0.7.14",
+ ]
+@@ -4238,31 +4138,33 @@ dependencies = [
  [[package]]
  name = "gix-config-value"
--version = "0.15.3"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.16.0"
+ version = "0.17.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "2409cffa4fe8b303847d5b6ba8df9da9ba65d302fc5ee474ea0cac5afde79840"
++checksum = "563361198101cedc975fe5760c91ac2e4126eec22216e81b659b45289feaf1ea"
  dependencies = [
   "bitflags 2.10.0",
   "bstr",
-- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+ "gix-path",
+- "gix-path 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-path 0.11.0",
   "libc",
-  "thiserror 2.0.17",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
  ]
  
  [[package]]
  name = "gix-credentials"
--version = "0.32.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.33.0"
+ version = "0.35.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "752cc9d771a65c0a6e7ac601848a08513e9e2b9e25804a354108305e2ef18c5a"
++checksum = "b6ef04ac6b0b9cb75b02afaab4045eafb7b59be41815fbfaaa184a2280af2146"
  dependencies = [
   "bstr",
   "gix-command",
   "gix-config-value",
-- "gix-date 0.11.0",
-- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+ "gix-date 0.11.1",
-+ "gix-path",
+- "gix-date 0.13.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-path 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-date",
++ "gix-path 0.11.0",
   "gix-prompt",
-  "gix-sec 0.12.2",
-- "gix-trace 0.1.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-sec 0.13.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-trace 0.1.17 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-sec",
 + "gix-trace",
   "gix-url",
   "serde",
-  "thiserror 2.0.17",
-@@ -4248,8 +4241,9 @@ dependencies = [
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+ ]
  
  [[package]]
- name = "gix-date"
--version = "0.11.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.11.1"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "c0a1259955c76335c9d1a8c511811b10dbc800ffeeca3daea1e0aadd0c98f6b7"
+@@ -4272,19 +4174,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "12553b32d1da25671f31c0b084bf1e5cb6d5ef529254d04ec33cdc890bd7f687"
  dependencies = [
   "bstr",
+- "gix-error 0.0.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "itoa",
+- "jiff",
+- "smallvec",
+-]
+-
+-[[package]]
+-name = "gix-date"
+-version = "0.13.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
+-dependencies = [
+- "bstr",
+- "gix-error 0.0.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-error",
   "itoa",
-@@ -4261,43 +4255,45 @@ dependencies = [
- 
+  "jiff",
+  "serde",
+@@ -4294,43 +4184,45 @@ dependencies = [
  [[package]]
  name = "gix-diff"
--version = "0.55.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.56.0"
+ version = "0.58.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "3ebc8f56f3300d3c5f98d927b11762ef98e35ddbf9ebf3bdbdb53dbc6d9cbb7e"
++checksum = "26bcd367b2c5dbf6bec9ce02ca59eab179fc82cf39f15ec83549ee25c255c99f"
  dependencies = [
   "bstr",
-- "gix-attributes 0.28.1",
-+ "gix-attributes 0.29.0",
+- "gix-attributes 0.30.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-attributes",
   "gix-command",
   "gix-filter",
-- "gix-fs 0.17.0",
-- "gix-hash 0.20.1",
-- "gix-index 0.43.0",
-- "gix-object 0.52.0",
-- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+ "gix-fs 0.18.0",
-+ "gix-hash 0.21.0",
-+ "gix-index 0.44.0",
-+ "gix-object 0.53.0",
-+ "gix-path",
+- "gix-fs 0.19.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-hash 0.22.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-index 0.46.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-object 0.55.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-path 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-fs",
++ "gix-hash",
++ "gix-index",
++ "gix-object",
++ "gix-path 0.11.0",
   "gix-pathspec",
-- "gix-tempfile 19.0.1",
-- "gix-trace 0.1.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-traverse 0.49.0",
-- "gix-worktree 0.44.0",
-+ "gix-tempfile 20.0.0",
+- "gix-tempfile 21.0.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-trace 0.1.17 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-traverse 0.52.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-worktree 0.47.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-tempfile",
 + "gix-trace",
-+ "gix-traverse 0.50.0",
-+ "gix-worktree 0.45.0",
++ "gix-traverse",
++ "gix-worktree",
   "imara-diff",
-  "thiserror 2.0.17",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
  ]
  
  [[package]]
  name = "gix-dir"
--version = "0.17.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.18.0"
+ version = "0.20.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "40d285a847a95b3c76c0f7b17143bdc68c917d3f9f772bfd4c83fbadb7497067"
++checksum = "004129e2c93798141d68ff08cb7f1b3d909c0212747fb8b05c8989635ba90a4e"
  dependencies = [
   "bstr",
-- "gix-discover 0.43.0",
-- "gix-fs 0.17.0",
-- "gix-ignore 0.17.1",
-- "gix-index 0.43.0",
-- "gix-object 0.52.0",
-- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+ "gix-discover 0.44.0",
-+ "gix-fs 0.18.0",
-+ "gix-ignore 0.18.0",
-+ "gix-index 0.44.0",
-+ "gix-object 0.53.0",
-+ "gix-path",
+- "gix-discover 0.46.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-fs 0.19.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-ignore 0.19.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-index 0.46.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-object 0.55.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-path 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-discover",
++ "gix-fs",
++ "gix-ignore",
++ "gix-index",
++ "gix-object",
++ "gix-path 0.11.0",
   "gix-pathspec",
-- "gix-trace 0.1.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-trace 0.1.17 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 - "gix-utils 0.3.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-worktree 0.44.0",
+- "gix-worktree 0.47.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "thiserror 2.0.17",
 + "gix-trace",
 + "gix-utils",
-+ "gix-worktree 0.45.0",
-  "thiserror 2.0.17",
++ "gix-worktree",
++ "thiserror 2.0.18",
  ]
  
-@@ -4311,7 +4307,7 @@ dependencies = [
-  "dunce",
-  "gix-fs 0.15.0",
-  "gix-hash 0.18.0",
-- "gix-path 0.10.22 (registry+https://github.com/rust-lang/crates.io-index)",
-+ "gix-path",
-  "gix-ref 0.52.1",
-  "gix-sec 0.11.0",
-  "thiserror 2.0.17",
-@@ -4319,15 +4315,16 @@ dependencies = [
- 
- [[package]]
- name = "gix-discover"
--version = "0.43.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.44.0"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "3f2fe2922c3358a93f5e5b62c1c6d856f59ed863f5fd2da1929f66567d3b0e12"
+ [[package]]
+@@ -4341,25 +4233,11 @@ checksum = "950b027b861c6863ddf1b075672ec1ef2006b95c4d12284fc1ec4cdb1ab6639e"
  dependencies = [
   "bstr",
   "dunce",
-- "gix-fs 0.17.0",
-- "gix-hash 0.20.1",
-- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-ref 0.55.0",
-+ "gix-fs 0.18.0",
-+ "gix-hash 0.21.0",
-+ "gix-path",
-+ "gix-ref 0.56.0",
-  "gix-sec 0.12.2",
-  "thiserror 2.0.17",
- ]
-@@ -4338,9 +4335,9 @@ version = "0.42.1"
- source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "56f4399af6ec4fd9db84dd4cf9656c5c785ab492ab40a7c27ea92b4241923fed"
- dependencies = [
-- "gix-path 0.10.22 (registry+https://github.com/rust-lang/crates.io-index)",
-- "gix-trace 0.1.15 (registry+https://github.com/rust-lang/crates.io-index)",
-- "gix-utils 0.3.1 (registry+https://github.com/rust-lang/crates.io-index)",
-+ "gix-path",
-+ "gix-trace",
-+ "gix-utils",
-  "libc",
-  "prodash 29.0.2",
-  "walkdir",
-@@ -4348,40 +4345,42 @@ dependencies = [
+- "gix-fs 0.19.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-path 0.11.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-ref 0.58.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-sec 0.13.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "thiserror 2.0.17",
+-]
+-
+-[[package]]
+-name = "gix-discover"
+-version = "0.46.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
+-dependencies = [
+- "bstr",
+- "dunce",
+- "gix-fs 0.19.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-path 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-ref 0.58.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-sec 0.13.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "thiserror 2.0.17",
++ "gix-fs",
++ "gix-path 0.11.0",
++ "gix-ref",
++ "gix-sec",
++ "thiserror 2.0.18",
+ ]
  
  [[package]]
+@@ -4371,44 +4249,23 @@ dependencies = [
+  "bstr",
+ ]
+ 
+-[[package]]
+-name = "gix-error"
+-version = "0.0.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
+-dependencies = [
+- "bstr",
+-]
+-
+ [[package]]
  name = "gix-features"
--version = "0.44.1"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.45.0"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "ba0ba40b1ca17f2cb3987c8d54e596aba924201cd8e5947098b441067e6686a0"
+ version = "0.46.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "6a407957e21dc5e6c87086e50e5114a2f9240f9cb11699588a6d900d53cb6c70"
+-dependencies = [
+- "gix-path 0.11.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-trace 0.1.17 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-utils 0.3.1 (registry+https://github.com/rust-lang/crates.io-index)",
+- "libc",
+- "prodash",
+- "walkdir",
+-]
+-
+-[[package]]
+-name = "gix-features"
+-version = "0.46.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
  dependencies = [
   "bytes",
   "crc32fast",
   "crossbeam-channel",
-- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-trace 0.1.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-path 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-trace 0.1.17 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 - "gix-utils 0.3.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+ "gix-path",
++ "gix-path 0.11.0",
 + "gix-trace",
 + "gix-utils",
   "libc",
-- "libz-rs-sys",
   "once_cell",
   "parking_lot",
-  "prodash 30.0.1",
-  "thiserror 2.0.17",
+  "prodash",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
   "walkdir",
-+ "zlib-rs",
+  "zlib-rs",
  ]
- 
+@@ -4416,21 +4273,22 @@ dependencies = [
  [[package]]
  name = "gix-filter"
--version = "0.22.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.23.0"
+ version = "0.25.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "22c005832d42de07bacdef53d3b87f6067e765b9753f85788655a1b4a20fc2b6"
++checksum = "7240442915cdd74e1f889566695ce0d0c23c7185b13318a1232ce646af0d18ad"
  dependencies = [
   "bstr",
   "encoding_rs",
-- "gix-attributes 0.28.1",
-+ "gix-attributes 0.29.0",
+- "gix-attributes 0.30.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-attributes",
   "gix-command",
-- "gix-hash 0.20.1",
-- "gix-object 0.52.0",
-+ "gix-hash 0.21.0",
-+ "gix-object 0.53.0",
+- "gix-hash 0.22.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-object 0.55.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-hash",
++ "gix-object",
   "gix-packetline",
-- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-path 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 - "gix-quote 0.6.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-trace 0.1.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-trace 0.1.17 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 - "gix-utils 0.3.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+ "gix-path",
++ "gix-path 0.11.0",
 + "gix-quote",
 + "gix-trace",
 + "gix-utils",
   "smallvec",
-  "thiserror 2.0.17",
- ]
-@@ -4395,21 +4394,22 @@ dependencies = [
-  "bstr",
-  "fastrand",
-  "gix-features 0.42.1",
-- "gix-path 0.10.22 (registry+https://github.com/rust-lang/crates.io-index)",
-- "gix-utils 0.3.1 (registry+https://github.com/rust-lang/crates.io-index)",
-+ "gix-path",
-+ "gix-utils",
-  "thiserror 2.0.17",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
  ]
  
  [[package]]
- name = "gix-fs"
--version = "0.17.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.18.0"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "95b160a13547a64d67a02d894e4f5502a2a5f98635c89931f6bb9c7a4c80c7db"
+@@ -4441,23 +4299,10 @@ checksum = "ba74fa163d3b2ba821d5cd207d55fe3daac3d1099613a8559c812d2b15b3c39a"
  dependencies = [
   "bstr",
   "fastrand",
-- "gix-features 0.44.1",
-- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-features 0.46.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-path 0.11.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-utils 0.3.1 (registry+https://github.com/rust-lang/crates.io-index)",
+- "thiserror 2.0.17",
+-]
+-
+-[[package]]
+-name = "gix-fs"
+-version = "0.19.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
+-dependencies = [
+- "bstr",
+- "fastrand",
+- "gix-features 0.46.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-path 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 - "gix-utils 0.3.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+ "gix-features 0.45.0",
-+ "gix-path",
+- "thiserror 2.0.17",
++ "gix-features",
++ "gix-path 0.11.0",
 + "gix-utils",
-  "thiserror 2.0.17",
- ]
- 
-@@ -4422,18 +4422,19 @@ dependencies = [
-  "bitflags 2.10.0",
-  "bstr",
-  "gix-features 0.42.1",
-- "gix-path 0.10.22 (registry+https://github.com/rust-lang/crates.io-index)",
-+ "gix-path",
++ "thiserror 2.0.18",
  ]
  
  [[package]]
- name = "gix-glob"
--version = "0.22.1"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.23.0"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "e8546300aee4c65c5862c22a3e321124a69b654a61a8b60de546a9284812b7e2"
+@@ -4468,19 +4313,8 @@ checksum = "b03e6cd88cc0dc1eafa1fddac0fb719e4e74b6ea58dd016e71125fde4a326bee"
  dependencies = [
   "bitflags 2.10.0",
   "bstr",
-- "gix-features 0.44.1",
-- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+ "gix-features 0.45.0",
-+ "gix-path",
+- "gix-features 0.46.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-path 0.11.0 (registry+https://github.com/rust-lang/crates.io-index)",
+-]
+-
+-[[package]]
+-name = "gix-glob"
+-version = "0.24.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
+-dependencies = [
+- "bitflags 2.10.0",
+- "bstr",
+- "gix-features 0.46.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-path 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-features",
++ "gix-path 0.11.0",
   "serde",
  ]
  
-@@ -4451,11 +4452,12 @@ dependencies = [
- 
- [[package]]
- name = "gix-hash"
--version = "0.20.1"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.21.0"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "0799db4b114b97da340a3acd6b65f4ef4d325a590acef867ab0e51729b8b761c"
+@@ -4491,21 +4325,10 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "2b8e11ea6bbd0fd4ab4a1c66812dd3cc25921a41315b120f352997725a4c79d6"
  dependencies = [
   "faster-hex",
-- "gix-features 0.44.1",
-+ "gix-features 0.45.0",
+- "gix-features 0.46.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "sha1-checked",
+- "thiserror 2.0.17",
+-]
+-
+-[[package]]
+-name = "gix-hash"
+-version = "0.22.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
+-dependencies = [
+- "faster-hex",
+- "gix-features 0.46.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-features",
   "serde",
   "sha1-checked",
-  "thiserror 2.0.17",
-@@ -4474,10 +4476,11 @@ dependencies = [
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+ ]
  
  [[package]]
- name = "gix-hashtable"
--version = "0.10.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.11.0"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "222f7428636020bef272a87ed833ea48bf5fb3193f99852ae16fbb5a602bd2f0"
+@@ -4514,17 +4337,7 @@ version = "0.12.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "52f1eecdd006390cbed81f105417dbf82a6fe40842022006550f2e32484101da"
  dependencies = [
-- "gix-hash 0.20.1",
-+ "gix-hash 0.21.0",
+- "gix-hash 0.22.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "hashbrown 0.16.1",
+- "parking_lot",
+-]
+-
+-[[package]]
+-name = "gix-hashtable"
+-version = "0.12.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
+-dependencies = [
+- "gix-hash 0.22.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-hash",
   "hashbrown 0.16.1",
   "parking_lot",
  ]
-@@ -4490,20 +4493,21 @@ checksum = "ae358c3c96660b10abc7da63c06788dfded603e717edbd19e38c6477911b71c8"
- dependencies = [
-  "bstr",
-  "gix-glob 0.20.1",
-- "gix-path 0.10.22 (registry+https://github.com/rust-lang/crates.io-index)",
-- "gix-trace 0.1.15 (registry+https://github.com/rust-lang/crates.io-index)",
-+ "gix-path",
-+ "gix-trace",
-  "unicode-bom",
- ]
- 
- [[package]]
- name = "gix-ignore"
--version = "0.17.1"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.18.0"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "dfa727fdf54fd9fb53fa3fbb1a5c17172d3073e8e336bf155f3cac3e25b81b21"
+@@ -4536,21 +4349,9 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "8953d87c13267e296d547f0fc7eaa8aa8fa5b2a9a34ab1cd5857f25240c7d299"
  dependencies = [
   "bstr",
-- "gix-glob 0.22.1",
-- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-trace 0.1.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+ "gix-glob 0.23.0",
-+ "gix-path",
+- "gix-glob 0.24.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-path 0.11.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-trace 0.1.17 (registry+https://github.com/rust-lang/crates.io-index)",
+- "unicode-bom",
+-]
+-
+-[[package]]
+-name = "gix-ignore"
+-version = "0.19.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
+-dependencies = [
+- "bstr",
+- "gix-glob 0.24.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-path 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-trace 0.1.17 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-glob",
++ "gix-path 0.11.0",
 + "gix-trace",
   "serde",
   "unicode-bom",
  ]
-@@ -4518,47 +4522,48 @@ dependencies = [
+@@ -4565,50 +4366,23 @@ dependencies = [
   "bstr",
   "filetime",
   "fnv",
 - "gix-bitmap 0.2.15 (registry+https://github.com/rust-lang/crates.io-index)",
-+ "gix-bitmap",
-  "gix-features 0.42.1",
-  "gix-fs 0.15.0",
-  "gix-hash 0.18.0",
-  "gix-lock 17.1.0",
-  "gix-object 0.49.1",
-  "gix-traverse 0.46.2",
+- "gix-features 0.46.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-fs 0.19.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-hash 0.22.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-lock 21.0.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-object 0.55.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-traverse 0.52.0 (registry+https://github.com/rust-lang/crates.io-index)",
 - "gix-utils 0.3.1 (registry+https://github.com/rust-lang/crates.io-index)",
-- "gix-validate 0.10.1 (registry+https://github.com/rust-lang/crates.io-index)",
-+ "gix-utils",
-+ "gix-validate",
-  "hashbrown 0.14.5",
-  "itoa",
-  "libc",
-  "memmap2",
-- "rustix 1.1.2",
-+ "rustix",
-  "smallvec",
-  "thiserror 2.0.17",
- ]
- 
- [[package]]
- name = "gix-index"
--version = "0.43.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.44.0"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "015374c00aff762bb21dafbb73a2267583392b320cb4aef156805838752a4152"
- dependencies = [
-  "bitflags 2.10.0",
-  "bstr",
-  "filetime",
-  "fnv",
+- "gix-validate 0.11.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "hashbrown 0.16.1",
+- "itoa",
+- "libc",
+- "memmap2",
+- "rustix 1.1.3",
+- "smallvec",
+- "thiserror 2.0.17",
+-]
+-
+-[[package]]
+-name = "gix-index"
+-version = "0.46.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
+-dependencies = [
+- "bitflags 2.10.0",
+- "bstr",
+- "filetime",
+- "fnv",
 - "gix-bitmap 0.2.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-features 0.44.1",
-- "gix-fs 0.17.0",
-- "gix-hash 0.20.1",
-- "gix-lock 19.0.0",
-- "gix-object 0.52.0",
-- "gix-traverse 0.49.0",
+- "gix-features 0.46.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-fs 0.19.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-hash 0.22.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-lock 21.0.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-object 0.55.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-traverse 0.52.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 - "gix-utils 0.3.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-validate 0.10.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-validate 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 + "gix-bitmap",
-+ "gix-features 0.45.0",
-+ "gix-fs 0.18.0",
-+ "gix-hash 0.21.0",
-+ "gix-lock 20.0.0",
-+ "gix-object 0.53.0",
-+ "gix-traverse 0.50.0",
++ "gix-features",
++ "gix-fs",
++ "gix-hash",
++ "gix-lock",
++ "gix-object",
++ "gix-traverse",
 + "gix-utils",
-+ "gix-validate",
++ "gix-validate 0.11.0",
   "hashbrown 0.16.1",
   "itoa",
   "libc",
   "memmap2",
-- "rustix 1.1.2",
+- "rustix 1.1.3",
 + "rustix",
   "serde",
   "smallvec",
-  "thiserror 2.0.17",
-@@ -4571,67 +4576,71 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "570f8b034659f256366dc90f1a24924902f20acccd6a15be96d44d1269e7a796"
- dependencies = [
-  "gix-tempfile 17.1.0",
-- "gix-utils 0.3.1 (registry+https://github.com/rust-lang/crates.io-index)",
-+ "gix-utils",
-  "thiserror 2.0.17",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
  ]
  
  [[package]]
- name = "gix-lock"
--version = "19.0.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "20.0.0"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "beefa8f90ef048ab98375217777c6e74c53c9639b0c2978ea1886c41e7005322"
+@@ -4617,70 +4391,63 @@ version = "21.0.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "e16d406220ef9df105645a9ddcaa42e8c882ba920344ace866d0403570aea599"
  dependencies = [
-- "gix-tempfile 19.0.1",
+- "gix-tempfile 21.0.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-utils 0.3.1 (registry+https://github.com/rust-lang/crates.io-index)",
+- "thiserror 2.0.17",
+-]
+-
+-[[package]]
+-name = "gix-lock"
+-version = "21.0.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
+-dependencies = [
+- "gix-tempfile 21.0.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 - "gix-utils 0.3.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+ "gix-tempfile 20.0.0",
+- "thiserror 2.0.17",
++ "gix-tempfile",
 + "gix-utils",
-  "thiserror 2.0.17",
++ "thiserror 2.0.18",
  ]
  
  [[package]]
  name = "gix-mailmap"
--version = "0.28.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.28.1"
+ version = "0.30.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "b3b7272fbfa52a197c0c4ec857a2ffb5710c6265f258ba43a4860695d4bcea00"
++checksum = "2e6fd521cb582620b7066b5b420ace1951cb84fe2241fa239b227e1a94fa25dc"
  dependencies = [
   "bstr",
-- "gix-actor 0.36.0",
-- "gix-date 0.11.0",
-+ "gix-actor 0.36.1",
-+ "gix-date 0.11.1",
+- "gix-actor 0.38.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-date 0.13.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-actor",
++ "gix-date",
   "serde",
-  "thiserror 2.0.17",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
  ]
  
  [[package]]
  name = "gix-merge"
--version = "0.8.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.9.0"
+ version = "0.11.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "4d27d44aac025200b77c00329c5a4c98b91254912c480cdf561bd772dd1d58c4"
++checksum = "d468c28f6b092626b93e24e6785fc890a87ca26823c37aefb411a40152504c17"
  dependencies = [
   "bstr",
   "gix-command",
   "gix-diff",
   "gix-filter",
-- "gix-fs 0.17.0",
-- "gix-hash 0.20.1",
-- "gix-index 0.43.0",
-- "gix-object 0.52.0",
-- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-fs 0.19.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-hash 0.22.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-index 0.46.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-object 0.55.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-path 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 - "gix-quote 0.6.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+ "gix-fs 0.18.0",
-+ "gix-hash 0.21.0",
-+ "gix-index 0.44.0",
-+ "gix-object 0.53.0",
-+ "gix-path",
++ "gix-fs",
++ "gix-hash",
++ "gix-index",
++ "gix-object",
++ "gix-path 0.11.0",
 + "gix-quote",
   "gix-revision",
-- "gix-revwalk 0.23.0",
-- "gix-tempfile 19.0.1",
-- "gix-trace 0.1.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-worktree 0.44.0",
-+ "gix-revwalk 0.24.0",
-+ "gix-tempfile 20.0.0",
+- "gix-revwalk 0.26.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-tempfile 21.0.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-trace 0.1.17 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-worktree 0.47.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-revwalk",
++ "gix-tempfile",
 + "gix-trace",
-+ "gix-worktree 0.45.0",
++ "gix-worktree",
   "imara-diff",
-  "thiserror 2.0.17",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
  ]
  
  [[package]]
  name = "gix-negotiate"
--version = "0.23.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.24.0"
+ version = "0.26.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "0873ebf26bd54c5c8c83635dc1963ebf644d351601d6a0d3e5c712dffdace135"
++checksum = "00dff6d49869f16b8900da7c27b886a45cbf641b1e45aab355d012afe4266b7f"
  dependencies = [
   "bitflags 2.10.0",
-- "gix-commitgraph 0.30.1",
-- "gix-date 0.11.0",
-- "gix-hash 0.20.1",
-- "gix-object 0.52.0",
-- "gix-revwalk 0.23.0",
-+ "gix-commitgraph 0.31.0",
-+ "gix-date 0.11.1",
-+ "gix-hash 0.21.0",
-+ "gix-object 0.53.0",
-+ "gix-revwalk 0.24.0",
+- "gix-commitgraph 0.32.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-date 0.13.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-hash 0.22.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-object 0.55.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-revwalk 0.26.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-commitgraph",
++ "gix-date",
++ "gix-hash",
++ "gix-object",
++ "gix-revwalk",
   "smallvec",
-  "thiserror 2.0.17",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
  ]
-@@ -4648,9 +4657,9 @@ dependencies = [
-  "gix-features 0.42.1",
-  "gix-hash 0.18.0",
-  "gix-hashtable 0.8.1",
-- "gix-path 0.10.22 (registry+https://github.com/rust-lang/crates.io-index)",
-- "gix-utils 0.3.1 (registry+https://github.com/rust-lang/crates.io-index)",
-- "gix-validate 0.10.1 (registry+https://github.com/rust-lang/crates.io-index)",
-+ "gix-path",
-+ "gix-utils",
-+ "gix-validate",
-  "itoa",
-  "smallvec",
-  "thiserror 2.0.17",
-@@ -4659,18 +4668,19 @@ dependencies = [
  
  [[package]]
- name = "gix-object"
--version = "0.52.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.53.0"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "7ec9557a30ab9abfec4d67975413e3099509ed5da599c901ea40f7da52755128"
+@@ -4690,92 +4457,75 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "4d3f705c977d90ace597049252ae1d7fec907edc0fa7616cc91bf5508d0f4006"
  dependencies = [
   "bstr",
-- "gix-actor 0.36.0",
-- "gix-date 0.11.0",
-- "gix-features 0.44.1",
-- "gix-hash 0.20.1",
-- "gix-hashtable 0.10.0",
-- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-actor 0.38.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-date 0.13.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-features 0.46.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-hash 0.22.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-hashtable 0.12.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-path 0.11.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-utils 0.3.1 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-validate 0.11.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "itoa",
+- "smallvec",
+- "thiserror 2.0.17",
+- "winnow 0.7.14",
+-]
+-
+-[[package]]
+-name = "gix-object"
+-version = "0.55.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
+-dependencies = [
+- "bstr",
+- "gix-actor 0.38.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-date 0.13.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-features 0.46.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-hash 0.22.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-hashtable 0.12.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-path 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 - "gix-utils 0.3.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-validate 0.10.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+ "gix-actor 0.36.1",
-+ "gix-date 0.11.1",
-+ "gix-features 0.45.0",
-+ "gix-hash 0.21.0",
-+ "gix-hashtable 0.11.0",
-+ "gix-path",
+- "gix-validate 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-actor",
++ "gix-date",
++ "gix-features",
++ "gix-hash",
++ "gix-hashtable",
++ "gix-path 0.11.0",
 + "gix-utils",
-+ "gix-validate",
++ "gix-validate 0.11.0",
   "itoa",
   "serde",
   "smallvec",
-@@ -4680,19 +4690,20 @@ dependencies = [
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "winnow 0.7.14",
+ ]
  
  [[package]]
  name = "gix-odb"
--version = "0.72.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.73.0"
+ version = "0.75.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "6a7eb6f7017bf94ce8cf00da03a8a32d4199fcbee6940c5bba213ca98d01d78f"
++checksum = "1d59882d2fdab5e609b0c452a6ef9a3bd12ef6b694be4f82ab8f126ad0969864"
  dependencies = [
   "arc-swap",
-- "gix-date 0.11.0",
-- "gix-features 0.44.1",
-- "gix-fs 0.17.0",
-- "gix-hash 0.20.1",
-- "gix-hashtable 0.10.0",
-- "gix-object 0.52.0",
-+ "gix-date 0.11.1",
-+ "gix-features 0.45.0",
-+ "gix-fs 0.18.0",
-+ "gix-hash 0.21.0",
-+ "gix-hashtable 0.11.0",
-+ "gix-object 0.53.0",
+- "gix-features 0.46.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-fs 0.19.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-hash 0.22.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-hashtable 0.12.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-object 0.55.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-features",
++ "gix-fs",
++ "gix-hash",
++ "gix-hashtable",
++ "gix-object",
   "gix-pack",
-- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-path 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 - "gix-quote 0.6.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+ "gix-path",
++ "gix-path 0.11.0",
 + "gix-quote",
   "parking_lot",
   "serde",
   "tempfile",
-@@ -4701,17 +4712,18 @@ dependencies = [
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+ ]
  
  [[package]]
  name = "gix-pack"
--version = "0.62.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.63.0"
+ version = "0.65.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "bb0811847c93e98e1694ae0f519fb52af62da1cebeaf0a764840e392c6e41b38"
++checksum = "8c44db57ebbbeaad9972c2a60662142660427a1f0a7529314d53fefb4fedad24"
  dependencies = [
   "clru",
-- "gix-chunk 0.4.12 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-features 0.44.1",
-- "gix-hash 0.20.1",
-- "gix-hashtable 0.10.0",
-- "gix-object 0.52.0",
-- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-tempfile 19.0.1",
+- "gix-chunk 0.5.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-error 0.0.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-features 0.46.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-hash 0.22.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-hashtable 0.12.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-object 0.55.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-path 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-tempfile 21.0.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 + "gix-chunk",
-+ "gix-features 0.45.0",
-+ "gix-hash 0.21.0",
-+ "gix-hashtable 0.11.0",
-+ "gix-object 0.53.0",
-+ "gix-path",
-+ "gix-tempfile 20.0.0",
++ "gix-error",
++ "gix-features",
++ "gix-hash",
++ "gix-hashtable",
++ "gix-object",
++ "gix-path 0.11.0",
++ "gix-tempfile",
   "memmap2",
   "parking_lot",
   "serde",
-@@ -4723,11 +4735,12 @@ dependencies = [
+  "smallvec",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "uluru",
+ ]
+ 
  [[package]]
  name = "gix-packetline"
- version = "0.20.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
+ version = "0.21.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "fad0ffb982a289888087a165d3e849cbac724f2aa5431236b050dd2cb9c7de31"
++checksum = "6c333badf342e9c2392800a96b9f2cf5bcb33906d2577d6ec923756ff4008a3f"
  dependencies = [
   "bstr",
   "faster-hex",
-- "gix-trace 0.1.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-trace 0.1.17 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "thiserror 2.0.17",
 + "gix-trace",
-  "thiserror 2.0.17",
++ "thiserror 2.0.18",
  ]
  
-@@ -4738,68 +4751,60 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ [[package]]
+@@ -4785,9 +4535,9 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "7cb06c3e4f8eed6e24fd915fa93145e28a511f4ea0e768bae16673e05ed3f366"
  dependencies = [
   "bstr",
-- "gix-trace 0.1.15 (registry+https://github.com/rust-lang/crates.io-index)",
-- "gix-validate 0.10.1 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-trace 0.1.17 (registry+https://github.com/rust-lang/crates.io-index)",
++ "gix-trace",
+  "gix-validate 0.10.1",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+ ]
+ 
+ [[package]]
+@@ -4797,71 +4547,63 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "c7c3cd795cad18c7acbc6bafe34bfb34ac7273ee81133793f9d1516dd9faf922"
+ dependencies = [
+  "bstr",
+- "gix-trace 0.1.17 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-validate 0.11.0 (registry+https://github.com/rust-lang/crates.io-index)",
 - "thiserror 2.0.17",
 -]
 -
 -[[package]]
 -name = "gix-path"
--version = "0.10.22"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
+-version = "0.11.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 -dependencies = [
 - "bstr",
-- "gix-trace 0.1.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-validate 0.10.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-trace 0.1.17 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-validate 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "thiserror 2.0.17",
 + "gix-trace",
-+ "gix-validate",
-  "thiserror 2.0.17",
++ "gix-validate 0.11.0",
++ "thiserror 2.0.18",
  ]
  
  [[package]]
  name = "gix-pathspec"
--version = "0.13.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.14.0"
+ version = "0.15.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "ed9e0c881933c37a7ef45288d6c5779c4a7b3ad240b4c37657e1d9829eb90085"
++checksum = "3df6fd8e514d8b99ec5042ee17909a17750ccf54d0b8b30c850954209c800322"
  dependencies = [
   "bitflags 2.10.0",
   "bstr",
-- "gix-attributes 0.28.1",
-+ "gix-attributes 0.29.0",
+- "gix-attributes 0.30.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-attributes",
   "gix-config-value",
-- "gix-glob 0.22.1",
-- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+ "gix-glob 0.23.0",
-+ "gix-path",
-  "thiserror 2.0.17",
+- "gix-glob 0.24.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-path 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "thiserror 2.0.17",
++ "gix-glob",
++ "gix-path 0.11.0",
++ "thiserror 2.0.18",
  ]
  
  [[package]]
  name = "gix-prompt"
--version = "0.11.2"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.12.0"
+ version = "0.13.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "974b142ea650fb0050a301958f49c8cc68929c36f686e9606a381ce39da34fd9"
++checksum = "6d48536da48fa4ae9d99bf46479f37a19a58427711e1927c80790856d4a490f6"
  dependencies = [
   "gix-command",
   "gix-config-value",
   "parking_lot",
-- "rustix 1.1.2",
+- "rustix 1.1.3",
+- "thiserror 2.0.17",
 + "rustix",
-  "thiserror 2.0.17",
++ "thiserror 2.0.18",
  ]
  
  [[package]]
  name = "gix-protocol"
--version = "0.53.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.54.0"
+ version = "0.56.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "21348ce0b01fb5e3850e9014733d5ddf6bfeebb100967246572e6b02a29a4fef"
++checksum = "54f20837b0c70b65f6ac77886be033de3b69d5879f99128b47c42665ab0a17c2"
  dependencies = [
   "bstr",
   "gix-credentials",
-- "gix-date 0.11.0",
-- "gix-features 0.44.1",
-- "gix-hash 0.20.1",
-- "gix-lock 19.0.0",
-+ "gix-date 0.11.1",
-+ "gix-features 0.45.0",
-+ "gix-hash 0.21.0",
-+ "gix-lock 20.0.0",
+- "gix-date 0.13.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-features 0.46.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-hash 0.22.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-lock 21.0.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-date",
++ "gix-features",
++ "gix-hash",
++ "gix-lock",
   "gix-negotiate",
-- "gix-object 0.52.0",
-- "gix-ref 0.55.0",
-+ "gix-object 0.53.0",
-+ "gix-ref 0.56.0",
+- "gix-object 0.55.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-ref 0.58.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-object",
++ "gix-ref",
   "gix-refspec",
-- "gix-revwalk 0.23.0",
-+ "gix-revwalk 0.24.0",
+- "gix-revwalk 0.26.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-revwalk",
   "gix-shallow",
-- "gix-trace 0.1.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-trace 0.1.17 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 + "gix-trace",
   "gix-transport",
 - "gix-utils 0.3.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 + "gix-utils",
   "maybe-async",
   "serde",
-  "thiserror 2.0.17",
-@@ -4813,17 +4818,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "winnow 0.7.14",
+ ]
+ 
+@@ -4872,18 +4614,8 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "e912ec04b7b1566a85ad486db0cab6b9955e3e32bcd3c3a734542ab3af084c5b"
  dependencies = [
   "bstr",
@@ -1424,325 +1996,383 @@ index 6ee5075ea..291e43241 100644
 -[[package]]
 -name = "gix-quote"
 -version = "0.6.1"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 -dependencies = [
 - "bstr",
 - "gix-utils 0.3.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "thiserror 2.0.17",
 + "gix-utils",
-  "thiserror 2.0.17",
++ "thiserror 2.0.18",
  ]
  
-@@ -4839,10 +4834,10 @@ dependencies = [
-  "gix-hash 0.18.0",
-  "gix-lock 17.1.0",
-  "gix-object 0.49.1",
-- "gix-path 0.10.22 (registry+https://github.com/rust-lang/crates.io-index)",
-+ "gix-path",
-  "gix-tempfile 17.1.0",
-- "gix-utils 0.3.1 (registry+https://github.com/rust-lang/crates.io-index)",
-- "gix-validate 0.10.1 (registry+https://github.com/rust-lang/crates.io-index)",
-+ "gix-utils",
-+ "gix-validate",
-  "memmap2",
-  "thiserror 2.0.17",
-  "winnow 0.7.14",
-@@ -4850,19 +4845,20 @@ dependencies = [
- 
  [[package]]
- name = "gix-ref"
--version = "0.55.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
+@@ -4892,72 +4624,54 @@ version = "0.58.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "5cf780dcd9ac99fd3fcfc8523479a0e2ffd55f5e0be63e5e3248fb7e46cff966"
+ dependencies = [
+- "gix-actor 0.38.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-features 0.46.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-fs 0.19.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-hash 0.22.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-lock 21.0.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-object 0.55.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-path 0.11.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-tempfile 21.0.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-utils 0.3.1 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-validate 0.11.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "memmap2",
+- "thiserror 2.0.17",
+- "winnow 0.7.14",
+-]
+-
+-[[package]]
+-name = "gix-ref"
+-version = "0.58.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 -dependencies = [
-- "gix-actor 0.36.0",
-- "gix-features 0.44.1",
-- "gix-fs 0.17.0",
-- "gix-hash 0.20.1",
-- "gix-lock 19.0.0",
-- "gix-object 0.52.0",
-- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-tempfile 19.0.1",
+- "gix-actor 0.38.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-features 0.46.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-fs 0.19.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-hash 0.22.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-lock 21.0.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-object 0.55.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-path 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-tempfile 21.0.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 - "gix-utils 0.3.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-validate 0.10.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+version = "0.56.0"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "16f21c66e188cb95207d30c9b2d21b0d234f570dbb97d8fd493081b6990dcb9d"
-+dependencies = [
-+ "gix-actor 0.36.1",
-+ "gix-features 0.45.0",
-+ "gix-fs 0.18.0",
-+ "gix-hash 0.21.0",
-+ "gix-lock 20.0.0",
-+ "gix-object 0.53.0",
-+ "gix-path",
-+ "gix-tempfile 20.0.0",
+- "gix-validate 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-actor",
++ "gix-features",
++ "gix-fs",
++ "gix-hash",
++ "gix-lock",
++ "gix-object",
++ "gix-path 0.11.0",
++ "gix-tempfile",
 + "gix-utils",
-+ "gix-validate",
++ "gix-validate 0.11.0",
   "memmap2",
   "serde",
-  "thiserror 2.0.17",
-@@ -4871,32 +4867,34 @@ dependencies = [
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "winnow 0.7.14",
+ ]
  
  [[package]]
  name = "gix-refspec"
--version = "0.33.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.34.0"
+ version = "0.36.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "853157fd71394f7f382af2e28a7cd78c5c7bd28b7c5d7de7272e1ec97a869159"
++checksum = "60ce400a770a7952e45267803192cc2d1fe0afa08e2c08dde32e04c7908c6e61"
  dependencies = [
   "bstr",
-- "gix-glob 0.22.1",
-- "gix-hash 0.20.1",
-+ "gix-glob 0.23.0",
-+ "gix-hash 0.21.0",
+- "gix-error 0.0.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-glob 0.24.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-hash 0.22.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-error",
++ "gix-glob",
++ "gix-hash",
   "gix-revision",
-- "gix-validate 0.10.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+ "gix-validate",
+- "gix-validate 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-validate 0.11.0",
   "smallvec",
-  "thiserror 2.0.17",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
  ]
  
  [[package]]
  name = "gix-revision"
--version = "0.37.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.38.0"
+ version = "0.40.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "63c1956637d13fe273178f425c04b0458ea678c150cb8ed325957a63cb1136f6"
++checksum = "c719cf7d669439e1fca735bd1c4de54d43c5d30e8883fd6063c4924b213d70c9"
  dependencies = [
   "bitflags 2.10.0",
   "bstr",
-- "gix-commitgraph 0.30.1",
-- "gix-date 0.11.0",
-- "gix-hash 0.20.1",
-- "gix-hashtable 0.10.0",
-- "gix-object 0.52.0",
-- "gix-revwalk 0.23.0",
-- "gix-trace 0.1.15 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+ "gix-commitgraph 0.31.0",
-+ "gix-date 0.11.1",
-+ "gix-hash 0.21.0",
-+ "gix-hashtable 0.11.0",
-+ "gix-object 0.53.0",
-+ "gix-revwalk 0.24.0",
+- "gix-commitgraph 0.32.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-date 0.13.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-error 0.0.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-hash 0.22.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-hashtable 0.12.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-object 0.55.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-revwalk 0.26.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-trace 0.1.17 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-commitgraph",
++ "gix-date",
++ "gix-error",
++ "gix-hash",
++ "gix-hashtable",
++ "gix-object",
++ "gix-revwalk",
 + "gix-trace",
   "serde",
-  "thiserror 2.0.17",
  ]
-@@ -4918,14 +4916,15 @@ dependencies = [
  
- [[package]]
- name = "gix-revwalk"
--version = "0.23.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.24.0"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "276d6ce81e71c18e6c9c3de2c5015e85a7495d1bf33e0a7587e997b8bd040715"
- dependencies = [
-- "gix-commitgraph 0.30.1",
-- "gix-date 0.11.0",
-- "gix-hash 0.20.1",
-- "gix-hashtable 0.10.0",
-- "gix-object 0.52.0",
-+ "gix-commitgraph 0.31.0",
-+ "gix-date 0.11.1",
-+ "gix-hash 0.21.0",
-+ "gix-hashtable 0.11.0",
-+ "gix-object 0.53.0",
+@@ -4967,29 +4681,14 @@ version = "0.26.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "194a50b30aa0c6e6de43c723359c5809a96275a3aa92d323ef7f58b1cdd60f16"
+ dependencies = [
+- "gix-commitgraph 0.32.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-date 0.13.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-error 0.0.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-hash 0.22.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-hashtable 0.12.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-object 0.55.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "smallvec",
+- "thiserror 2.0.17",
+-]
+-
+-[[package]]
+-name = "gix-revwalk"
+-version = "0.26.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
+-dependencies = [
+- "gix-commitgraph 0.32.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-date 0.13.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-error 0.0.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-hash 0.22.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-hashtable 0.12.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-object 0.55.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-commitgraph",
++ "gix-date",
++ "gix-error",
++ "gix-hash",
++ "gix-hashtable",
++ "gix-object",
   "smallvec",
-  "thiserror 2.0.17",
- ]
-@@ -4937,7 +4936,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "d0dabbc78c759ecc006b970339394951b2c8e1e38a37b072c105b80b84c308fd"
- dependencies = [
-  "bitflags 2.10.0",
-- "gix-path 0.10.22 (registry+https://github.com/rust-lang/crates.io-index)",
-+ "gix-path",
-  "libc",
-  "windows-sys 0.59.0",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
  ]
-@@ -4945,10 +4944,11 @@ dependencies = [
+ 
  [[package]]
- name = "gix-sec"
- version = "0.12.2"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "ea9962ed6d9114f7f100efe038752f41283c225bb507a2888903ac593dffa6be"
+@@ -4999,18 +4698,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "beeb3bc63696cf7acb5747a361693ebdbcaf25b5d27d2308f38e9782983e7bce"
  dependencies = [
   "bitflags 2.10.0",
-- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+ "gix-path",
+- "gix-path 0.11.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "libc",
+- "windows-sys 0.61.2",
+-]
+-
+-[[package]]
+-name = "gix-sec"
+-version = "0.13.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
+-dependencies = [
+- "bitflags 2.10.0",
+- "gix-path 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-path 0.11.0",
   "libc",
   "serde",
   "windows-sys 0.61.2",
-@@ -4956,46 +4956,49 @@ dependencies = [
- 
+@@ -5019,49 +4707,52 @@ dependencies = [
  [[package]]
  name = "gix-shallow"
--version = "0.6.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.7.0"
+ version = "0.8.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "9c1c467fb9f7ec1d33613c2ea5482de514bcb84b8222a793cdc4c71955832356"
++checksum = "f4f4660fed3786d28e7e57d31b2de9ab3bf846068e187ccc52ee513de19a0073"
  dependencies = [
   "bstr",
-- "gix-hash 0.20.1",
-- "gix-lock 19.0.0",
-+ "gix-hash 0.21.0",
-+ "gix-lock 20.0.0",
+- "gix-hash 0.22.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-lock 21.0.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-hash",
++ "gix-lock",
   "serde",
-  "thiserror 2.0.17",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
  ]
  
  [[package]]
  name = "gix-status"
--version = "0.22.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.23.0"
+ version = "0.25.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "1084eb17030ddbda1705c94ff6f79678dd7f15762deda74edf0f38e33711079c"
++checksum = "b0c994dbca7f038cfcde6337673523bab6e6b4f544b5046f5120a02bdeafff33"
  dependencies = [
   "bstr",
   "filetime",
   "gix-diff",
   "gix-dir",
-- "gix-features 0.44.1",
-+ "gix-features 0.45.0",
+- "gix-features 0.46.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-features",
   "gix-filter",
-- "gix-fs 0.17.0",
-- "gix-hash 0.20.1",
-- "gix-index 0.43.0",
-- "gix-object 0.52.0",
-- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+ "gix-fs 0.18.0",
-+ "gix-hash 0.21.0",
-+ "gix-index 0.44.0",
-+ "gix-object 0.53.0",
-+ "gix-path",
+- "gix-fs 0.19.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-hash 0.22.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-index 0.46.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-object 0.55.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-path 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-fs",
++ "gix-hash",
++ "gix-index",
++ "gix-object",
++ "gix-path 0.11.0",
   "gix-pathspec",
-- "gix-worktree 0.44.0",
-+ "gix-worktree 0.45.0",
+- "gix-worktree 0.47.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-worktree",
   "portable-atomic",
-  "thiserror 2.0.17",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
  ]
  
  [[package]]
  name = "gix-submodule"
--version = "0.22.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.23.0"
+ version = "0.25.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "fe0b0d02a3c5968a2d86de2a56ab28c3b50aa28d8324d49383b7bd71d26e6d84"
++checksum = "db1840fe723c6264ee596e5a179e1b9a2df59351f09bae9cea570a472a790bc0"
  dependencies = [
   "bstr",
   "gix-config",
-- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+ "gix-path",
+- "gix-path 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-path 0.11.0",
   "gix-pathspec",
   "gix-refspec",
   "gix-url",
-@@ -5019,11 +5022,12 @@ dependencies = [
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+ ]
  
  [[package]]
- name = "gix-tempfile"
--version = "19.0.1"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "20.0.0"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "816bbb99bbf8cd329e38342594528506f224c4937a6341dbd1d16ee4082f621c"
+@@ -5069,24 +4760,13 @@ name = "gix-tempfile"
+ version = "21.0.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "d280bba7c547170e42d5228fc6e76c191fb5a7c88808ff61af06460404d1fd91"
+-dependencies = [
+- "gix-fs 0.19.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "libc",
+- "parking_lot",
+- "signal-hook 0.4.1",
+- "signal-hook-registry",
+- "tempfile",
+-]
+-
+-[[package]]
+-name = "gix-tempfile"
+-version = "21.0.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
  dependencies = [
   "dashmap",
-- "gix-fs 0.17.0",
-+ "gix-fs 0.18.0",
+- "gix-fs 0.19.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-fs",
   "libc",
   "parking_lot",
++ "signal-hook 0.4.3",
++ "signal-hook-registry",
   "tempfile",
-@@ -5055,33 +5059,29 @@ dependencies = [
+ ]
  
- [[package]]
- name = "gix-trace"
--version = "0.1.15"
-+version = "0.1.16"
+@@ -5100,11 +4780,11 @@ dependencies = [
+  "crc",
+  "fastrand",
+  "fs_extra",
+- "gix-discover 0.46.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-fs 0.19.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-lock 21.0.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-tempfile 21.0.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-worktree 0.47.0 (registry+https://github.com/rust-lang/crates.io-index)",
++ "gix-discover",
++ "gix-fs",
++ "gix-lock",
++ "gix-tempfile",
++ "gix-worktree",
+  "io-close",
+  "is_ci",
+  "parking_lot",
+@@ -5118,32 +4798,28 @@ name = "gix-trace"
+ version = "0.1.17"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "1d3f59a8de2934f6391b6b3a1a7654eae18961fcb9f9c843533fed34ad0f3457"
+ checksum = "6e42a4c2583357721ba2d887916e78df504980f22f1182df06997ce197b89504"
 -
 -[[package]]
 -name = "gix-trace"
--version = "0.1.15"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+checksum = "edd971cd6961fb1ebb29a0052a4ab04d8498dbf363c122e137b04753a3bbb5c3"
+-version = "0.1.17"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
  dependencies = [
-  "tracing-core",
+- "tracing",
++ "tracing-core",
  ]
  
  [[package]]
  name = "gix-transport"
--version = "0.50.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.51.0"
+ version = "0.53.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "03c5445af84383b949856a36accfde9f90bdfc10bb1f640f105917f9d5419509"
++checksum = "de1064c7ffa5a915014a6a5b71fbc5299462ae655348bed23e083b4a735076c3"
  dependencies = [
   "base64 0.22.1",
   "bstr",
   "gix-command",
   "gix-credentials",
-- "gix-features 0.44.1",
-+ "gix-features 0.45.0",
+- "gix-features 0.46.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-features",
   "gix-packetline",
 - "gix-quote 0.6.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-sec 0.13.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
 + "gix-quote",
-  "gix-sec 0.12.2",
++ "gix-sec",
   "gix-url",
-- "reqwest 0.12.24",
-+ "reqwest 0.12.27",
+  "reqwest 0.13.1",
   "serde",
-  "thiserror 2.0.17",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
  ]
-@@ -5105,28 +5105,30 @@ dependencies = [
  
  [[package]]
- name = "gix-traverse"
--version = "0.49.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.50.0"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "c1f7582730a236aba16b4c9a5e9ac64bcbe7f155a38ae5938320de96760beb23"
+@@ -5153,42 +4829,27 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "37f8b53b4c56b01c43a4491c4edfe2ce66c654eb86232205172ceb1650d21c55"
  dependencies = [
   "bitflags 2.10.0",
-- "gix-commitgraph 0.30.1",
-- "gix-date 0.11.0",
-- "gix-hash 0.20.1",
-- "gix-hashtable 0.10.0",
-- "gix-object 0.52.0",
-- "gix-revwalk 0.23.0",
-+ "gix-commitgraph 0.31.0",
-+ "gix-date 0.11.1",
-+ "gix-hash 0.21.0",
-+ "gix-hashtable 0.11.0",
-+ "gix-object 0.53.0",
-+ "gix-revwalk 0.24.0",
+- "gix-commitgraph 0.32.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-date 0.13.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-hash 0.22.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-hashtable 0.12.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-object 0.55.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-revwalk 0.26.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "smallvec",
+- "thiserror 2.0.17",
+-]
+-
+-[[package]]
+-name = "gix-traverse"
+-version = "0.52.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
+-dependencies = [
+- "bitflags 2.10.0",
+- "gix-commitgraph 0.32.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-date 0.13.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-hash 0.22.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-hashtable 0.12.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-object 0.55.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-revwalk 0.26.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-commitgraph",
++ "gix-date",
++ "gix-hash",
++ "gix-hashtable",
++ "gix-object",
++ "gix-revwalk",
   "smallvec",
-  "thiserror 2.0.17",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
  ]
  
  [[package]]
  name = "gix-url"
--version = "0.33.2"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.34.0"
+ version = "0.35.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "cff1996dfb9430b3699d89224c674169c1ae355eacc52bf30a03c0b8bffe73d9"
++checksum = "1ca2e50308a8373069e71970939f43ea4a1b5f422cf807d048ebcf07dcc02b2c"
  dependencies = [
   "bstr",
-- "gix-features 0.44.1",
-- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+ "gix-features 0.45.0",
-+ "gix-path",
+- "gix-path 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-path 0.11.0",
   "percent-encoding",
   "serde",
-  "thiserror 2.0.17",
-@@ -5137,15 +5139,6 @@ name = "gix-utils"
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+ ]
+ 
+ [[package]]
+@@ -5196,15 +4857,6 @@ name = "gix-utils"
  version = "0.3.1"
  source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "befcdbdfb1238d2854591f760a48711bed85e72d80a10e8f2f93f656746ef7c5"
@@ -1754,115 +2384,229 @@ index 6ee5075ea..291e43241 100644
 -[[package]]
 -name = "gix-utils"
 -version = "0.3.1"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
  dependencies = [
   "bstr",
   "fastrand",
-@@ -5162,15 +5155,6 @@ dependencies = [
-  "thiserror 2.0.17",
+@@ -5218,7 +4870,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "5b1e63a5b516e970a594f870ed4571a8fdcb8a344e7bd407a20db8bd61dbfde4"
+ dependencies = [
+  "bstr",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+ ]
+ 
+ [[package]]
+@@ -5230,14 +4882,6 @@ dependencies = [
+  "bstr",
  ]
  
 -[[package]]
 -name = "gix-validate"
--version = "0.10.1"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
+-version = "0.11.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 -dependencies = [
 - "bstr",
-- "thiserror 2.0.17",
 -]
 -
  [[package]]
  name = "gix-worktree"
- version = "0.41.0"
-@@ -5186,42 +5170,44 @@ dependencies = [
-  "gix-ignore 0.15.0",
-  "gix-index 0.40.1",
-  "gix-object 0.49.1",
-- "gix-path 0.10.22 (registry+https://github.com/rust-lang/crates.io-index)",
-- "gix-validate 0.10.1 (registry+https://github.com/rust-lang/crates.io-index)",
-+ "gix-path",
-+ "gix-validate",
- ]
- 
- [[package]]
- name = "gix-worktree"
--version = "0.44.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.45.0"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "e0ac49293df83b81da60ad8313f0376a5a7d6b11739ea7e97c0e1ba17b63d2a6"
+ version = "0.47.0"
+@@ -5245,50 +4889,34 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "ef2ad658586ec0039b03e96c664f08b7cb7a2b7cca6947a9c856c9ed59b807b1"
  dependencies = [
   "bstr",
-- "gix-attributes 0.28.1",
-- "gix-features 0.44.1",
-- "gix-fs 0.17.0",
-- "gix-glob 0.22.1",
-- "gix-hash 0.20.1",
-- "gix-ignore 0.17.1",
-- "gix-index 0.43.0",
-- "gix-object 0.52.0",
-- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-validate 0.10.1 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-+ "gix-attributes 0.29.0",
-+ "gix-features 0.45.0",
-+ "gix-fs 0.18.0",
-+ "gix-glob 0.23.0",
-+ "gix-hash 0.21.0",
-+ "gix-ignore 0.18.0",
-+ "gix-index 0.44.0",
-+ "gix-object 0.53.0",
-+ "gix-path",
-+ "gix-validate",
+- "gix-attributes 0.30.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-fs 0.19.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-glob 0.24.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-hash 0.22.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-ignore 0.19.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-index 0.46.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-object 0.55.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-path 0.11.0 (registry+https://github.com/rust-lang/crates.io-index)",
+- "gix-validate 0.11.0 (registry+https://github.com/rust-lang/crates.io-index)",
+-]
+-
+-[[package]]
+-name = "gix-worktree"
+-version = "0.47.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
+-dependencies = [
+- "bstr",
+- "gix-attributes 0.30.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-fs 0.19.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-glob 0.24.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-hash 0.22.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-ignore 0.19.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-index 0.46.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-object 0.55.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-path 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-validate 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-attributes",
++ "gix-fs",
++ "gix-glob",
++ "gix-hash",
++ "gix-ignore",
++ "gix-index",
++ "gix-object",
++ "gix-path 0.11.0",
++ "gix-validate 0.11.0",
   "serde",
  ]
  
  [[package]]
  name = "gix-worktree-state"
--version = "0.22.0"
--source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#169c17c099eb366ee11ba99c3d957f2403ae1bf5"
-+version = "0.23.0"
+ version = "0.25.0"
+-source = "git+https://github.com/GitoxideLabs/gitoxide?branch=main#75ac1d05b3c97eda9a20f22c6cd7f90554df37ab"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "35c6ca09a99ff8d95b4ab4085a94547f89e39164ef23989f9df07257a353f7ef"
++checksum = "9895abc7654cbd8e102d6a765d3bdfa1567fcd5d2849b8e3d3da6405d64913c9"
  dependencies = [
   "bstr",
-- "gix-features 0.44.1",
-+ "gix-features 0.45.0",
+- "gix-features 0.46.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-features",
   "gix-filter",
-- "gix-fs 0.17.0",
-- "gix-index 0.43.0",
-- "gix-object 0.52.0",
-- "gix-path 0.10.22 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
-- "gix-worktree 0.44.0",
-+ "gix-fs 0.18.0",
-+ "gix-index 0.44.0",
-+ "gix-object 0.53.0",
-+ "gix-path",
-+ "gix-worktree 0.45.0",
+- "gix-fs 0.19.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-index 0.46.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-object 0.55.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-path 0.11.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
+- "gix-worktree 0.47.0 (git+https://github.com/GitoxideLabs/gitoxide?branch=main)",
++ "gix-fs",
++ "gix-index",
++ "gix-object",
++ "gix-path 0.11.0",
++ "gix-worktree",
   "io-close",
-  "thiserror 2.0.17",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+ ]
+ 
+ [[package]]
+@@ -5325,7 +4953,7 @@ dependencies = [
+  "proc-macro-error",
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -5417,7 +5045,7 @@ dependencies = [
+  "proc-macro-error",
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -5432,7 +5060,7 @@ dependencies = [
+  "futures-sink",
+  "futures-util",
+  "http 0.2.12",
+- "indexmap 2.12.1",
++ "indexmap 2.13.0",
+  "slab",
+  "tokio",
+  "tokio-util",
+@@ -5441,9 +5069,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "h2"
+-version = "0.4.12"
++version = "0.4.13"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "f3c0b69cfcb4e1b9f1bf2f53f95f766e4661169728ec61cd3fe5a0166f2d1386"
++checksum = "2f44da3a8150a6703ed5d34e164b875fd14c2cdab9af1252a9a1020bde2bdc54"
+ dependencies = [
+  "atomic-waker",
+  "bytes",
+@@ -5451,7 +5079,7 @@ dependencies = [
+  "futures-core",
+  "futures-sink",
+  "http 1.4.0",
+- "indexmap 2.12.1",
++ "indexmap 2.13.0",
+  "slab",
+  "tokio",
+  "tokio-util",
+@@ -5715,7 +5343,7 @@ dependencies = [
+  "bytes",
+  "futures-channel",
+  "futures-core",
+- "h2 0.4.12",
++ "h2 0.4.13",
+  "http 1.4.0",
+  "http-body 1.0.1",
+  "httparse",
+@@ -5751,13 +5379,13 @@ dependencies = [
+  "http 1.4.0",
+  "hyper 1.8.1",
+  "hyper-util",
+- "rustls 0.23.35",
++ "rustls 0.23.36",
+  "rustls-native-certs",
+  "rustls-pki-types",
+  "tokio",
+  "tokio-rustls 0.26.4",
+  "tower-service",
+- "webpki-roots 1.0.4",
++ "webpki-roots 1.0.5",
  ]
-@@ -5705,9 +5691,9 @@ dependencies = [
+ 
+ [[package]]
+@@ -5791,14 +5419,13 @@ dependencies = [
  
  [[package]]
  name = "hyper-util"
 -version = "0.1.18"
-+version = "0.1.19"
++version = "0.1.20"
  source = "registry+https://github.com/rust-lang/crates.io-index"
 -checksum = "52e9a2a24dc5c6821e71a7030e1e14b7b632acac55c40e9d2e082c621261bb56"
-+checksum = "727805d60e7938b76b826a6ef209eb70eaa1812794f9424d4a4e2d740662df5f"
++checksum = "96547c2556ec9d12fb1578c4eaf448b04993e7fb79cbaad930a656880a6bdfa0"
  dependencies = [
   "base64 0.22.1",
   "bytes",
-@@ -5726,7 +5712,7 @@ dependencies = [
+  "futures-channel",
+- "futures-core",
+  "futures-util",
+  "http 1.4.0",
+  "http-body 1.0.1",
+@@ -5807,8 +5434,8 @@ dependencies = [
+  "libc",
+  "percent-encoding",
+  "pin-project-lite",
+- "socket2 0.6.1",
+- "system-configuration",
++ "socket2 0.6.2",
++ "system-configuration 0.7.0",
   "tokio",
   "tower-service",
   "tracing",
-- "windows-registry",
-+ "windows-registry 0.6.1",
- ]
+@@ -5817,9 +5444,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "iana-time-zone"
+-version = "0.1.64"
++version = "0.1.65"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "33e57f83510bb73707521ebaffa789ec8caf86f9657cad665b092b581d40e9fb"
++checksum = "e31bc9ad994ba00e440a8aa5c9ef0ec67d5cb5e5cb0cc7f8b744a35b389cc470"
+ dependencies = [
+  "android_system_properties",
+  "core-foundation-sys",
+@@ -5841,9 +5468,9 @@ dependencies = [
  
  [[package]]
-@@ -5811,9 +5797,9 @@ checksum = "7aedcccd01fc5fe81e6b489c15b247b8b0690feb23304303a9e560f37efc560a"
+ name = "ico"
+-version = "0.4.0"
++version = "0.5.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "cc50b891e4acf8fe0e71ef88ec43ad82ee07b3810ad09de10f1d01f072ed4b98"
++checksum = "3e795dff5605e0f04bff85ca41b51a96b83e80b281e96231bcaaf1ac35103371"
+ dependencies = [
+  "byteorder",
+  "png 0.17.16",
+@@ -5897,9 +5524,9 @@ checksum = "7aedcccd01fc5fe81e6b489c15b247b8b0690feb23304303a9e560f37efc560a"
  
  [[package]]
  name = "icu_properties"
@@ -1874,7 +2618,7 @@ index 6ee5075ea..291e43241 100644
  dependencies = [
   "icu_collections",
   "icu_locale_core",
-@@ -5825,9 +5811,9 @@ dependencies = [
+@@ -5911,9 +5538,9 @@ dependencies = [
  
  [[package]]
  name = "icu_properties_data"
@@ -1886,37 +2630,49 @@ index 6ee5075ea..291e43241 100644
  
  [[package]]
  name = "icu_provider"
-@@ -5974,14 +5960,15 @@ dependencies = [
+@@ -6009,9 +5636,9 @@ dependencies = [
  
  [[package]]
- name = "insta"
--version = "1.44.3"
-+version = "1.45.0"
+ name = "indexmap"
+-version = "2.12.1"
++version = "2.13.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "b5c943d4415edd8153251b6f197de5eb1640e56d84e8d9159bea190421c73698"
-+checksum = "b76866be74d68b1595eb8060cb9191dca9c021db2316558e52ddc5d55d41b66c"
+-checksum = "0ad4bb2b565bca0645f4d68c5c9af97fba094e9791da685bf83cb5f3ce74acf2"
++checksum = "7714e70437a7dc3ac8eb7e6f8df75fd8eb422675fc7678aff7364301092b1017"
  dependencies = [
-  "console",
-  "once_cell",
-  "serde",
-  "similar",
-+ "tempfile",
- ]
- 
- [[package]]
-@@ -6061,9 +6048,9 @@ dependencies = [
+  "equivalent",
+  "hashbrown 0.16.1",
+@@ -6060,9 +5687,9 @@ dependencies = [
  
  [[package]]
- name = "itoa"
--version = "1.0.15"
-+version = "1.0.16"
+ name = "insta"
+-version = "1.46.0"
++version = "1.46.3"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "4a5f13b858c8d314ee3e8f639011f7ccefe71f97f96e50151fb991f267928e2c"
-+checksum = "7ee5b5339afb4c41626dde77b7a611bd4f2c202b897852b4bcf5d03eddc61010"
+-checksum = "1b66886d14d18d420ab5052cbff544fc5d34d0b2cdd35eb5976aaa10a4a472e5"
++checksum = "e82db8c87c7f1ccecb34ce0c24399b8a73081427f3c7c50a5d597925356115e4"
+ dependencies = [
+  "console",
+  "once_cell",
+@@ -6098,9 +5725,9 @@ checksum = "469fb0b9cefa57e3ef31275ee7cacb78f2fdca44e4765491884a2b119d4eb130"
  
  [[package]]
- name = "javascriptcore-rs"
-@@ -6116,9 +6103,9 @@ dependencies = [
+ name = "iri-string"
+-version = "0.7.9"
++version = "0.7.10"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "4f867b9d1d896b67beb18518eda36fdb77a32ea590de864f1325b294a6d14397"
++checksum = "c91338f0783edbd6195decb37bae672fd3b165faffb89bf7b9e6942f8b1a731a"
+ dependencies = [
+  "memchr",
+  "serde",
+@@ -6209,14 +5836,14 @@ checksum = "e0c84ee7f197eca9a86c6fd6cb771e55eb991632f15f2bc3ca6ec838929e6e78"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
  
  [[package]]
  name = "jiff-tzdb"
@@ -1928,27 +2684,37 @@ index 6ee5075ea..291e43241 100644
  
  [[package]]
  name = "jiff-tzdb-platform"
-@@ -6163,9 +6150,9 @@ dependencies = [
+@@ -6261,9 +5888,9 @@ dependencies = [
  
  [[package]]
  name = "js-sys"
 -version = "0.3.82"
-+version = "0.3.83"
++version = "0.3.85"
  source = "registry+https://github.com/rust-lang/crates.io-index"
 -checksum = "b011eec8cc36da2aab2d5cff675ec18454fad408585853910a202391cf9f8e65"
-+checksum = "464a3709c7f55f1f721e5389aa6ea4e3bc6aba669353300af094b29ffbdde1d8"
++checksum = "8c942ebf8e95485ca0d52d97da7c5a2c387d0e7f0ba4c35e93bfcaee045955b3"
  dependencies = [
   "once_cell",
   "wasm-bindgen",
-@@ -6316,24 +6303,24 @@ checksum = "2c4a545a15244c7d945065b5d392b2d2d7f21526fba56ce51467b06ed445e8f7"
+@@ -6357,7 +5984,7 @@ checksum = "02cb977175687f33fa4afa0c95c112b987ea1443e5a51c8f8ff27dc618270cc2"
+ dependencies = [
+  "cssparser",
+  "html5ever",
+- "indexmap 2.12.1",
++ "indexmap 2.13.0",
+  "selectors",
+ ]
  
- [[package]]
- name = "libc"
--version = "0.2.177"
-+version = "0.2.178"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "2874a2af47a2325c2001a6e6fad9b16a53b802102b528163885171cf92b15976"
-+checksum = "37c93d8daa9d8a012fd8ab92f088405fb202ea0b6ab73ee2482ae66af4f42091"
+@@ -6387,7 +6014,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "6e9ec52138abedcc58dc17a7c6c0c00a2bdb4f3427c7f63fa97fd0d859155caf"
+ dependencies = [
+  "gtk-sys",
+- "libloading 0.7.4",
++ "libloading",
+  "once_cell",
+ ]
+ 
+@@ -6405,9 +6032,9 @@ checksum = "bcc35a38544a891a5f7c865aca548a982ccb3b8650a5b06d0fd33a10283c56fc"
  
  [[package]]
  name = "libdbus-sys"
@@ -1960,51 +2726,36 @@ index 6ee5075ea..291e43241 100644
  dependencies = [
   "pkg-config",
  ]
+@@ -6436,25 +6063,15 @@ dependencies = [
+  "winapi",
+ ]
  
- [[package]]
- name = "libgit2-sys"
--version = "0.18.2+1.9.1"
-+version = "0.18.3+1.9.2"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "1c42fe03df2bd3c53a3a9c7317ad91d80c81cd1fb0caec8d7cc4cd2bfa10c222"
-+checksum = "c9b3acc4b91781bb0b3386669d325163746af5f6e4f73e6d2d630e09a35f3487"
- dependencies = [
-  "cc",
-  "libc",
-@@ -6365,13 +6352,13 @@ dependencies = [
- 
+-[[package]]
+-name = "libloading"
+-version = "0.8.9"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "d7c4b02199fee7c5d21a5ae7d8cfa79a6ef5bb2fc834d6e9058e89c825efdc55"
+-dependencies = [
+- "cfg-if",
+- "windows-link 0.2.1",
+-]
+-
  [[package]]
  name = "libredox"
 -version = "0.1.10"
-+version = "0.1.11"
++version = "0.1.12"
  source = "registry+https://github.com/rust-lang/crates.io-index"
 -checksum = "416f7e718bdb06000964960ffa43b4335ad4012ae8b99060261aa4a8088d5ccb"
-+checksum = "df15f6eac291ed1cf25865b1ee60399f57e7c227e7f51bdbd4c5270396a9ed50"
++checksum = "3d0b95e02c851351f877147b7deea7b1afb1df71b63aa5f8270716e0c5720616"
  dependencies = [
   "bitflags 2.10.0",
   "libc",
 - "redox_syscall",
-+ "redox_syscall 0.6.0",
++ "redox_syscall 0.7.0",
  ]
  
  [[package]]
-@@ -6399,15 +6386,6 @@ dependencies = [
-  "vcpkg",
- ]
- 
--[[package]]
--name = "libz-rs-sys"
--version = "0.5.2"
--source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "840db8cf39d9ec4dd794376f38acc40d0fc65eec2a8f484f7fd375b84602becd"
--dependencies = [
-- "zlib-rs",
--]
--
- [[package]]
- name = "libz-sys"
- version = "1.1.23"
-@@ -6430,12 +6408,6 @@ dependencies = [
+@@ -6504,12 +6121,6 @@ dependencies = [
   "libc",
  ]
  
@@ -2017,22 +2768,7 @@ index 6ee5075ea..291e43241 100644
  [[package]]
  name = "linux-raw-sys"
  version = "0.11.0"
-@@ -6465,11 +6437,11 @@ dependencies = [
- 
- [[package]]
- name = "log"
--version = "0.4.28"
-+version = "0.4.29"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "34080505efa8e45a4b816c349525ebe327ceaa8559756f0356cba97ef3bf7432"
-+checksum = "5e5032e24019045c762d3c0f28f5b6b8bbf38563a65908389bf7978758920897"
- dependencies = [
-- "serde",
-+ "serde_core",
-  "value-bag",
- ]
- 
-@@ -6492,8 +6464,8 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -6565,8 +6176,8 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "65fd3f75411f4725061682ed91f131946e912859d0044d39c4ec0aac818d7621"
  dependencies = [
   "cc",
@@ -2043,16 +2779,25 @@ index 6ee5075ea..291e43241 100644
   "time",
  ]
  
-@@ -6600,7 +6572,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "36c791ecdf977c99f45f23280405d7723727470f6689a5e6dbf513ac547ae10d"
+@@ -6612,7 +6223,7 @@ checksum = "88a9689d8d44bf9964484516275f5cd4c9b59457a6940c1d5d0ecbb94510a36b"
  dependencies = [
-  "serde",
-- "toml 0.9.8",
-+ "toml 0.9.10+spec-1.1.0",
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -6644,7 +6255,7 @@ checksum = "5cf92c10c7e361d6b99666ec1c6f9805b0bea2c3bd8c78dc6fe98ac5bd78db11"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
  ]
  
  [[package]]
-@@ -6681,9 +6653,9 @@ dependencies = [
+@@ -6744,9 +6355,9 @@ dependencies = [
  
  [[package]]
  name = "mio"
@@ -2064,7 +2809,7 @@ index 6ee5075ea..291e43241 100644
  dependencies = [
   "libc",
   "log",
-@@ -6699,9 +6671,9 @@ checksum = "dce6dd36094cac388f119d2e9dc82dc730ef91c32a6222170d630e5414b956e6"
+@@ -6762,9 +6373,9 @@ checksum = "dce6dd36094cac388f119d2e9dc82dc730ef91c32a6222170d630e5414b956e6"
  
  [[package]]
  name = "moxcms"
@@ -2076,7 +2821,7 @@ index 6ee5075ea..291e43241 100644
  dependencies = [
   "num-traits",
   "pxfm",
-@@ -6717,10 +6689,10 @@ dependencies = [
+@@ -6780,14 +6391,14 @@ dependencies = [
   "dpi",
   "gtk",
   "keyboard-types",
@@ -2089,7 +2834,30 @@ index 6ee5075ea..291e43241 100644
   "once_cell",
   "png 0.17.16",
   "serde",
-@@ -6853,7 +6825,7 @@ dependencies = [
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "windows-sys 0.60.2",
+ ]
+ 
+@@ -6797,7 +6408,7 @@ version = "0.7.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "6a51313c5820b0b02bd422f4b44776fbf47961755c74ce64afc73bfad10226c3"
+ dependencies = [
+- "getrandom 0.2.16",
++ "getrandom 0.2.17",
+ ]
+ 
+ [[package]]
+@@ -6809,7 +6420,7 @@ dependencies = [
+  "libc",
+  "log",
+  "openssl",
+- "openssl-probe",
++ "openssl-probe 0.1.6",
+  "openssl-sys",
+  "schannel",
+  "security-framework 2.11.1",
+@@ -6948,7 +6559,7 @@ dependencies = [
   "kqueue",
   "libc",
   "log",
@@ -2098,7 +2866,35 @@ index 6ee5075ea..291e43241 100644
   "notify-types",
   "walkdir",
   "windows-sys 0.60.2",
-@@ -6881,9 +6853,9 @@ checksum = "5e0826a989adedc2a244799e823aece04662b66609d96af8dff7ac6df9a8925d"
+@@ -6956,29 +6567,32 @@ dependencies = [
+ 
+ [[package]]
+ name = "notify-rust"
+-version = "4.11.7"
++version = "4.12.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "6442248665a5aa2514e794af3b39661a8e73033b1cc5e59899e1276117ee4400"
++checksum = "21af20a1b50be5ac5861f74af1a863da53a11c38684d9818d82f1c42f7fdc6c2"
+ dependencies = [
+  "futures-lite",
+  "log",
+  "mac-notification-sys",
+  "serde",
+  "tauri-winrt-notification",
+- "zbus 5.12.0",
++ "zbus 5.13.2",
+ ]
+ 
+ [[package]]
+ name = "notify-types"
+-version = "2.0.0"
++version = "2.1.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "5e0826a989adedc2a244799e823aece04662b66609d96af8dff7ac6df9a8925d"
++checksum = "42b8cfee0e339a0337359f3c88165702ac6e600dc01c0cc9579a92d62b08477a"
++dependencies = [
++ "bitflags 2.10.0",
++]
  
  [[package]]
  name = "ntapi"
@@ -2110,7 +2906,28 @@ index 6ee5075ea..291e43241 100644
  dependencies = [
   "winapi",
  ]
-@@ -7016,22 +6988,6 @@ dependencies = [
+@@ -7027,9 +6641,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "num-conv"
+-version = "0.1.0"
++version = "0.2.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "51d515d32fb182ee37cda2ccdcb92950d6a3c2893aa280e540671c2cd0f3b1d9"
++checksum = "cf97ec579c3c42f953ef76dbf8d55ac91fb219dde70e49aa4a6b7d74e9919050"
+ 
+ [[package]]
+ name = "num-integer"
+@@ -7090,7 +6704,7 @@ dependencies = [
+  "proc-macro-crate 3.4.0",
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -7111,22 +6725,6 @@ dependencies = [
   "malloc_buf",
  ]
  
@@ -2133,7 +2950,7 @@ index 6ee5075ea..291e43241 100644
  [[package]]
  name = "objc2"
  version = "0.6.3"
-@@ -7049,9 +7005,9 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -7144,9 +6742,9 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "d49e936b501e5c5bf01fda3a9452ff86dc3ea98ad5f283e1455153142d97518c"
  dependencies = [
   "bitflags 2.10.0",
@@ -2145,7 +2962,7 @@ index 6ee5075ea..291e43241 100644
   "objc2-cloud-kit",
   "objc2-core-data",
   "objc2-core-foundation",
-@@ -7059,8 +7015,8 @@ dependencies = [
+@@ -7154,8 +6752,8 @@ dependencies = [
   "objc2-core-image",
   "objc2-core-text",
   "objc2-core-video",
@@ -2156,7 +2973,7 @@ index 6ee5075ea..291e43241 100644
  ]
  
  [[package]]
-@@ -7070,8 +7026,8 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -7165,8 +6763,8 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "73ad74d880bb43877038da939b7427bba67e9dd42004a18b809ba7d87cee241c"
  dependencies = [
   "bitflags 2.10.0",
@@ -2167,7 +2984,7 @@ index 6ee5075ea..291e43241 100644
  ]
  
  [[package]]
-@@ -7081,8 +7037,8 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -7176,8 +6774,8 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "0b402a653efbb5e82ce4df10683b6b28027616a2715e90009947d50b8dd298fa"
  dependencies = [
   "bitflags 2.10.0",
@@ -2178,7 +2995,7 @@ index 6ee5075ea..291e43241 100644
  ]
  
  [[package]]
-@@ -7093,7 +7049,7 @@ checksum = "2a180dd8642fa45cdb7dd721cd4c11b1cadd4929ce112ebd8b9f5803cc79d536"
+@@ -7188,7 +6786,7 @@ checksum = "2a180dd8642fa45cdb7dd721cd4c11b1cadd4929ce112ebd8b9f5803cc79d536"
  dependencies = [
   "bitflags 2.10.0",
   "dispatch2",
@@ -2187,7 +3004,7 @@ index 6ee5075ea..291e43241 100644
  ]
  
  [[package]]
-@@ -7104,7 +7060,7 @@ checksum = "e022c9d066895efa1345f8e33e584b9f958da2fd4cd116792e15e07e4720a807"
+@@ -7199,7 +6797,7 @@ checksum = "e022c9d066895efa1345f8e33e584b9f958da2fd4cd116792e15e07e4720a807"
  dependencies = [
   "bitflags 2.10.0",
   "dispatch2",
@@ -2196,7 +3013,7 @@ index 6ee5075ea..291e43241 100644
   "objc2-core-foundation",
   "objc2-io-surface",
  ]
-@@ -7115,8 +7071,8 @@ version = "0.3.2"
+@@ -7210,8 +6808,8 @@ version = "0.3.2"
  source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "e5d563b38d2b97209f8e861173de434bd0214cf020e3423a52624cd1d989f006"
  dependencies = [
@@ -2207,7 +3024,7 @@ index 6ee5075ea..291e43241 100644
  ]
  
  [[package]]
-@@ -7125,8 +7081,8 @@ version = "0.3.2"
+@@ -7220,8 +6818,8 @@ version = "0.3.2"
  source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "ca347214e24bc973fc025fd0d36ebb179ff30536ed1f80252706db19ee452009"
  dependencies = [
@@ -2218,7 +3035,7 @@ index 6ee5075ea..291e43241 100644
  ]
  
  [[package]]
-@@ -7136,7 +7092,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -7231,7 +6829,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "0cde0dfb48d25d2b4862161a4d5fcc0e3c24367869ad306b0c9ec0073bfed92d"
  dependencies = [
   "bitflags 2.10.0",
@@ -2227,7 +3044,7 @@ index 6ee5075ea..291e43241 100644
   "objc2-core-foundation",
   "objc2-core-graphics",
  ]
-@@ -7148,7 +7104,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -7243,7 +6841,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "d425caf1df73233f29fd8a5c3e5edbc30d2d4307870f802d18f00d83dc5141a6"
  dependencies = [
   "bitflags 2.10.0",
@@ -2236,7 +3053,7 @@ index 6ee5075ea..291e43241 100644
   "objc2-core-foundation",
   "objc2-core-graphics",
   "objc2-io-surface",
-@@ -7169,18 +7125,6 @@ dependencies = [
+@@ -7264,18 +6862,6 @@ dependencies = [
   "cc",
  ]
  
@@ -2255,7 +3072,7 @@ index 6ee5075ea..291e43241 100644
  [[package]]
  name = "objc2-foundation"
  version = "0.3.2"
-@@ -7188,9 +7132,9 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -7283,9 +6869,9 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "e3e0adef53c21f888deb4fa59fc59f7eb17404926ee8a6f59f5df0fd7f9f3272"
  dependencies = [
   "bitflags 2.10.0",
@@ -2267,7 +3084,7 @@ index 6ee5075ea..291e43241 100644
   "objc2-core-foundation",
  ]
  
-@@ -7211,7 +7155,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -7306,7 +6892,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "180788110936d59bab6bd83b6060ffdfffb3b922ba1396b312ae795e1de9d81d"
  dependencies = [
   "bitflags 2.10.0",
@@ -2276,7 +3093,7 @@ index 6ee5075ea..291e43241 100644
   "objc2-core-foundation",
  ]
  
-@@ -7221,22 +7165,10 @@ version = "0.3.2"
+@@ -7316,22 +6902,10 @@ version = "0.3.2"
  source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "2a1e6550c4caed348956ce3370c9ffeca70bb1dbed4fa96112e7c6170e074586"
  dependencies = [
@@ -2300,7 +3117,7 @@ index 6ee5075ea..291e43241 100644
  [[package]]
  name = "objc2-osa-kit"
  version = "0.3.2"
-@@ -7244,22 +7176,9 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -7339,22 +6913,9 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "f112d1746737b0da274ef79a23aac283376f335f4095a083a267a082f21db0c0"
  dependencies = [
   "bitflags 2.10.0",
@@ -2325,7 +3142,7 @@ index 6ee5075ea..291e43241 100644
  ]
  
  [[package]]
-@@ -7269,9 +7188,9 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -7364,9 +6925,9 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "96c1358452b371bf9f104e21ec536d37a650eb10f7ee379fff67d2e08d537f1f"
  dependencies = [
   "bitflags 2.10.0",
@@ -2337,7 +3154,7 @@ index 6ee5075ea..291e43241 100644
  ]
  
  [[package]]
-@@ -7281,7 +7200,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -7376,7 +6937,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "709fe137109bd1e8b5a99390f77a7d8b2961dafc1a1c5db8f2e60329ad6d895a"
  dependencies = [
   "bitflags 2.10.0",
@@ -2346,7 +3163,7 @@ index 6ee5075ea..291e43241 100644
   "objc2-core-foundation",
  ]
  
-@@ -7292,8 +7211,8 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -7387,8 +6948,8 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "d87d638e33c06f577498cbcc50491496a3ed4246998a7fbba7ccb98b1e7eab22"
  dependencies = [
   "bitflags 2.10.0",
@@ -2357,7 +3174,7 @@ index 6ee5075ea..291e43241 100644
   "objc2-cloud-kit",
   "objc2-core-data",
   "objc2-core-foundation",
-@@ -7301,8 +7220,8 @@ dependencies = [
+@@ -7396,8 +6957,8 @@ dependencies = [
   "objc2-core-image",
   "objc2-core-location",
   "objc2-core-text",
@@ -2368,7 +3185,7 @@ index 6ee5075ea..291e43241 100644
   "objc2-user-notifications",
  ]
  
-@@ -7312,8 +7231,8 @@ version = "0.3.2"
+@@ -7407,8 +6968,8 @@ version = "0.3.2"
  source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "9df9128cbbfef73cda168416ccf7f837b62737d748333bfe9ab71c245d76613e"
  dependencies = [
@@ -2379,7 +3196,7 @@ index 6ee5075ea..291e43241 100644
  ]
  
  [[package]]
-@@ -7323,11 +7242,11 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -7418,11 +6979,11 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "b2e5aaab980c433cf470df9d7af96a7b46a9d892d521a2cbbb2f8a4c16751e7f"
  dependencies = [
   "bitflags 2.10.0",
@@ -2394,16 +3211,70 @@ index 6ee5075ea..291e43241 100644
   "objc2-javascript-core",
   "objc2-security",
  ]
-@@ -7357,7 +7276,7 @@ dependencies = [
-  "mime",
-  "parse_link_header",
-  "percent-encoding",
-- "reqwest 0.12.24",
-+ "reqwest 0.12.27",
-  "schemars 0.8.22",
+@@ -7445,11 +7006,11 @@ dependencies = [
+  "async-stream",
+  "log",
+  "reqwest 0.12.28",
+- "schemars 1.2.0",
++ "schemars 1.2.1",
   "serde",
   "serde_json",
-@@ -7451,15 +7370,15 @@ dependencies = [
+  "static_assertions",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "url",
+ ]
+ 
+@@ -7482,15 +7043,15 @@ dependencies = [
+ 
+ [[package]]
+ name = "opener"
+-version = "0.8.3"
++version = "0.8.4"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "cb9024962ab91e00c89d2a14352a8d0fc1a64346bf96f1839b45c09149564e47"
++checksum = "a2fa337e0cf13357c13ef1dc108df1333eb192f75fc170bea03fcf1fd404c2ee"
+ dependencies = [
+  "bstr",
+  "normpath",
+  "url",
+- "windows-sys 0.60.2",
+- "zbus 5.12.0",
++ "windows-sys 0.61.2",
++ "zbus 5.13.2",
+ ]
+ 
+ [[package]]
+@@ -7516,7 +7077,7 @@ checksum = "a948666b637a0f465e8564c73e89d4dde00d72d4d473cc972f390fc3dcee7d9c"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -7525,11 +7086,17 @@ version = "0.1.6"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "d05e27ee213611ffe7d6348b942e8f942b37114c00cc03cec254295a4a17852e"
+ 
++[[package]]
++name = "openssl-probe"
++version = "0.2.1"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "7c87def4c32ab89d880effc9e097653c8da5d6ef28e6b539d313baaacfbafcbe"
++
+ [[package]]
+ name = "openssl-src"
+-version = "300.5.4+3.5.4"
++version = "300.5.5+3.5.5"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "a507b3792995dae9b0df8a1c1e3771e8418b7c2d9f0baeba32e6fe8b06c7cb72"
++checksum = "3f1787d533e03597a7934fd0a765f0d28e94ecc5fb7789f8053b1e699a56f709"
+ dependencies = [
+  "cc",
+ ]
+@@ -7575,15 +7142,15 @@ dependencies = [
  
  [[package]]
  name = "os_info"
@@ -2423,7 +3294,7 @@ index 6ee5075ea..291e43241 100644
   "objc2-ui-kit",
   "serde",
   "windows-sys 0.61.2",
-@@ -7481,8 +7400,8 @@ version = "0.3.1"
+@@ -7605,12 +7172,12 @@ version = "0.3.1"
  source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "732c71caeaa72c065bb69d7ea08717bd3f4863a4f451402fc9513e29dbd5261b"
  dependencies = [
@@ -2434,7 +3305,12 @@ index 6ee5075ea..291e43241 100644
   "objc2-osa-kit",
   "serde",
   "serde_json",
-@@ -7538,7 +7457,7 @@ checksum = "2621685985a2ebf1c516881c026032ac7deafcda1a2c9b7850dc81e3dfcb64c1"
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+ ]
+ 
+ [[package]]
+@@ -7672,7 +7239,7 @@ checksum = "2621685985a2ebf1c516881c026032ac7deafcda1a2c9b7850dc81e3dfcb64c1"
  dependencies = [
   "cfg-if",
   "libc",
@@ -2443,11 +3319,56 @@ index 6ee5075ea..291e43241 100644
   "smallvec",
   "windows-link 0.2.1",
  ]
-@@ -7826,15 +7745,15 @@ dependencies = [
+@@ -7703,7 +7270,7 @@ checksum = "8701b58ea97060d5e5b155d383a69952a60943f0e6dfe30b04c287beb0b27455"
+ dependencies = [
+  "fixedbitset",
+  "hashbrown 0.15.5",
+- "indexmap 2.12.1",
++ "indexmap 2.13.0",
+  "serde",
+ ]
+ 
+@@ -7811,7 +7378,7 @@ dependencies = [
+  "phf_shared 0.11.3",
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -7838,7 +7405,7 @@ version = "0.11.3"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "67eabc2ef2a60eb7faa00097bd1ffdb5bd28e62bf39990626a582201b7a754e5"
+ dependencies = [
+- "siphasher 1.0.1",
++ "siphasher 1.0.2",
+ ]
+ 
+ [[package]]
+@@ -7858,7 +7425,7 @@ checksum = "6e918e4ff8c4549eb882f14b3a4bc8c8bc93de829416eacf579f1207a8fbf861"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -7897,7 +7464,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "740ebea15c5d1428f910cd1a5f52cebf8d25006245ed8ade92702f4943d91e07"
+ dependencies = [
+  "base64 0.22.1",
+- "indexmap 2.12.1",
++ "indexmap 2.13.0",
+  "quick-xml 0.38.4",
+  "serde",
+  "time",
+@@ -7939,21 +7506,21 @@ dependencies = [
   "concurrent-queue",
   "hermit-abi",
   "pin-project-lite",
-- "rustix 1.1.2",
+- "rustix 1.1.3",
 + "rustix",
   "windows-sys 0.61.2",
  ]
@@ -2455,14 +3376,22 @@ index 6ee5075ea..291e43241 100644
  [[package]]
  name = "portable-atomic"
 -version = "1.11.1"
-+version = "1.12.0"
++version = "1.13.1"
  source = "registry+https://github.com/rust-lang/crates.io-index"
 -checksum = "f84267b20a16ea918e43c6a88433c2d54fa145c92a811b5b047ccbe153674483"
-+checksum = "f59e70c4aef1e55797c2e8fd94a4f2a973fc972cfde0e0b05f683667b0cd39dd"
++checksum = "c33a9471896f1c69cecef8d20cbe2f7accd12527ce60845ff44c153bb2a21b49"
  
  [[package]]
  name = "portable-atomic-util"
-@@ -7926,7 +7845,7 @@ version = "3.4.0"
+-version = "0.2.4"
++version = "0.2.5"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "d8a2f0d8d040d7848a709caf78912debcc3f33ee4b3cac47d73d1e1069e83507"
++checksum = "7a9db96d7fa8782dd8c15ce32ffe8680bbd1e978a43bf51a34d39483540495f5"
+ dependencies = [
+  "portable-atomic",
+ ]
+@@ -8039,7 +7606,7 @@ version = "3.4.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "219cb19e96be00ab2e37d6e299658a0cfa83e52429179969b0f0121b4ac46983"
  dependencies = [
@@ -2471,7 +3400,68 @@ index 6ee5075ea..291e43241 100644
  ]
  
  [[package]]
-@@ -8090,9 +8009,9 @@ dependencies = [
+@@ -8085,7 +7652,7 @@ dependencies = [
+  "proc-macro-error-attr2",
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -8096,9 +7663,9 @@ checksum = "dc375e1527247fe1a97d8b7156678dfe7c1af2fc075c9a4db3690ecd2a148068"
+ 
+ [[package]]
+ name = "proc-macro2"
+-version = "1.0.103"
++version = "1.0.106"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "5ee95bc4ef87b8d5ba32e8b7714ccc834865276eab0aed5c9958d00ec45f49e8"
++checksum = "8fd00f0bb2e90d81d1044c2b32617f68fcb9fa3bb7640c23e9c748e53fb30934"
+ dependencies = [
+  "unicode-ident",
+ ]
+@@ -8114,9 +7681,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "prost"
+-version = "0.14.1"
++version = "0.14.3"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "7231bd9b3d3d33c86b58adbac74b5ec0ad9f496b19d22801d773636feaa95f3d"
++checksum = "d2ea70524a2f82d518bce41317d0fae74151505651af45faf1ffbd6fd33f0568"
+ dependencies = [
+  "bytes",
+  "prost-derive",
+@@ -8124,22 +7691,22 @@ dependencies = [
+ 
+ [[package]]
+ name = "prost-derive"
+-version = "0.14.1"
++version = "0.14.3"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "9120690fafc389a67ba3803df527d0ec9cbbc9cc45e4cc20b332996dfb672425"
++checksum = "27c6023962132f4b30eb4c172c91ce92d933da334c59c23cddee82358ddafb0b"
+ dependencies = [
+  "anyhow",
+  "itertools",
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+ name = "prost-types"
+-version = "0.14.1"
++version = "0.14.3"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "b9b4db3d6da204ed77bb26ba83b6122a73aeb2e87e25fbf7ad2e84c4ccbf8f72"
++checksum = "8991c4cbdb8bc5b11f0b074ffe286c30e523de90fee5ba8132f1399f23cb3dd7"
+ dependencies = [
+  "prost",
+ ]
+@@ -8193,9 +7760,9 @@ dependencies = [
  
  [[package]]
  name = "pxfm"
@@ -2483,15 +3473,97 @@ index 6ee5075ea..291e43241 100644
  dependencies = [
   "num-traits",
  ]
-@@ -8322,6 +8241,15 @@ dependencies = [
+@@ -8236,9 +7803,9 @@ dependencies = [
+  "quinn-proto",
+  "quinn-udp",
+  "rustc-hash",
+- "rustls 0.23.35",
+- "socket2 0.6.1",
+- "thiserror 2.0.17",
++ "rustls 0.23.36",
++ "socket2 0.6.2",
++ "thiserror 2.0.18",
+  "tokio",
+  "tracing",
+  "web-time",
+@@ -8257,10 +7824,10 @@ dependencies = [
+  "rand 0.9.2",
+  "ring",
+  "rustc-hash",
+- "rustls 0.23.35",
++ "rustls 0.23.36",
+  "rustls-pki-types",
+  "slab",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "tinyvec",
+  "tracing",
+  "web-time",
+@@ -8275,16 +7842,16 @@ dependencies = [
+  "cfg_aliases",
+  "libc",
+  "once_cell",
+- "socket2 0.6.1",
++ "socket2 0.6.2",
+  "tracing",
+  "windows-sys 0.60.2",
+ ]
+ 
+ [[package]]
+ name = "quote"
+-version = "1.0.42"
++version = "1.0.44"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "a338cc41d27e6cc6dce6cefc13a0729dfbb81c262b1f519331575dd80ef3067f"
++checksum = "21b2ebcf727b7760c461f091f9f0f539b77b8e87f2fd88131e7f1b433b3cece4"
+ dependencies = [
+  "proc-macro2",
+ ]
+@@ -8333,7 +7900,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "6db2770f06117d490610c7488547d543617b21bfa07796d7a12f6f1bd53850d1"
+ dependencies = [
+  "rand_chacha 0.9.0",
+- "rand_core 0.9.3",
++ "rand_core 0.9.5",
+ ]
+ 
+ [[package]]
+@@ -8363,7 +7930,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "d3022b5f1df60f26e1ffddd6c66e8aa15de382ae63b3a0c1bfc0e4d3e3f325cb"
+ dependencies = [
+  "ppv-lite86",
+- "rand_core 0.9.3",
++ "rand_core 0.9.5",
+ ]
+ 
+ [[package]]
+@@ -8381,14 +7948,14 @@ version = "0.6.4"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "ec0be4795e2f6a28069bec0b5ff3e2ac9bafc99e6a9a7dc3547996c5c816922c"
+ dependencies = [
+- "getrandom 0.2.16",
++ "getrandom 0.2.17",
+ ]
+ 
+ [[package]]
+ name = "rand_core"
+-version = "0.9.3"
++version = "0.9.5"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "99d9a13982dcf210057a8a78572b2217b667c3beacbf3a0d8b454f6f82837d38"
++checksum = "76afc826de14238e6e8c374ddcc1fa19e374fd8dd986b0d2af0d02377261d83c"
+ dependencies = [
+  "getrandom 0.3.4",
+ ]
+@@ -8426,13 +7993,22 @@ dependencies = [
   "bitflags 2.10.0",
  ]
  
 +[[package]]
 +name = "redox_syscall"
-+version = "0.6.0"
++version = "0.7.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "ec96166dafa0886eb81fe1c0a388bece180fbef2135f97c1e2cf8302e74b43b5"
++checksum = "49f3fe0889e69e2ae9e41f4d6c4c0181701d00e4697b356fb1f74173a5e0ee27"
 +dependencies = [
 + "bitflags 2.10.0",
 +]
@@ -2499,41 +3571,152 @@ index 6ee5075ea..291e43241 100644
  [[package]]
  name = "redox_users"
  version = "0.4.6"
-@@ -8451,14 +8379,14 @@ dependencies = [
- 
- [[package]]
- name = "reqwest"
--version = "0.12.24"
-+version = "0.12.27"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "9d0946410b9f7b082a427e4ef5c8ff541a88b357bc6c637c40db3a68ac70a36f"
-+checksum = "8e893f6bece5953520ddbb3f8f46f3ef36dd1fef4ee9b087c4b4a725fd5d10e4"
+ checksum = "ba009ff324d1fc1b900bd1fdb31564febe58a8ccc8a6fdbb93b543d33b13ca43"
  dependencies = [
-  "base64 0.22.1",
-  "bytes",
-  "cookie",
-- "cookie_store",
-+ "cookie_store 0.22.0",
-  "encoding_rs",
-  "futures-channel",
-  "futures-core",
-@@ -8510,7 +8438,7 @@ dependencies = [
-  "mime",
-  "nom 7.1.3",
-  "pin-project-lite",
-- "reqwest 0.12.24",
-+ "reqwest 0.12.27",
+- "getrandom 0.2.16",
++ "getrandom 0.2.17",
+  "libredox",
   "thiserror 1.0.69",
  ]
+@@ -8443,9 +8019,9 @@ version = "0.5.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "a4e608c6638b9c18977b00b475ac1f28d14e84b27d8d42f70e0bf1e3dec127ac"
+ dependencies = [
+- "getrandom 0.2.16",
++ "getrandom 0.2.17",
+  "libredox",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+ ]
  
-@@ -8530,17 +8458,17 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "ef2bee61e6cffa4635c72d7d81a84294e28f0930db0ddcb0f66d10244674ebed"
+ [[package]]
+@@ -8465,14 +8041,14 @@ checksum = "b7186006dcb21920990093f30e3dea63b7d6e977bf1256be20c3563a5db070da"
  dependencies = [
-  "ashpd",
-- "block2 0.6.2",
-+ "block2",
-  "dispatch2",
-  "glib-sys",
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+ name = "regex"
+-version = "1.12.2"
++version = "1.12.3"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "843bc0191f75f3e22651ae5f1e72939ab2f72a4bc30fa80a066bd66edefc24d4"
++checksum = "e10754a14b9137dd7b1e3e5b0493cc9171fdd105e0ab477f51b72e7f3ac0e276"
+ dependencies = [
+  "aho-corasick",
+  "memchr",
+@@ -8482,9 +8058,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "regex-automata"
+-version = "0.4.13"
++version = "0.4.14"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "5276caf25ac86c8d810222b3dbb938e512c55c6831a10f3e6ed1c93b84041f1c"
++checksum = "6e1dd4122fc1595e8162618945476892eefca7b88c52820e74af6262213cae8f"
+ dependencies = [
+  "aho-corasick",
+  "memchr",
+@@ -8493,9 +8069,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "regex-syntax"
+-version = "0.8.8"
++version = "0.8.9"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "7a2d987857b319362043e95f5353c0535c1f58eec5336fdfcf626430af7def58"
++checksum = "a96887878f22d7bad8a3b6dc5b7440e0ada9a245242924394987b21cf2210a4c"
+ 
+ [[package]]
+ name = "relative-path"
+@@ -8541,7 +8117,7 @@ dependencies = [
+  "serde_json",
+  "serde_urlencoded",
+  "sync_wrapper 0.1.2",
+- "system-configuration",
++ "system-configuration 0.5.1",
+  "tokio",
+  "tokio-rustls 0.24.1",
+  "tower-service",
+@@ -8567,7 +8143,7 @@ dependencies = [
+  "futures-channel",
+  "futures-core",
+  "futures-util",
+- "h2 0.4.12",
++ "h2 0.4.13",
+  "http 1.4.0",
+  "http-body 1.0.1",
+  "http-body-util",
+@@ -8583,7 +8159,7 @@ dependencies = [
+  "percent-encoding",
+  "pin-project-lite",
+  "quinn",
+- "rustls 0.23.35",
++ "rustls 0.23.36",
+  "rustls-native-certs",
+  "rustls-pki-types",
+  "serde",
+@@ -8602,7 +8178,7 @@ dependencies = [
+  "wasm-bindgen-futures",
+  "wasm-streams",
+  "web-sys",
+- "webpki-roots 1.0.4",
++ "webpki-roots 1.0.5",
+ ]
+ 
+ [[package]]
+@@ -8617,7 +8193,7 @@ dependencies = [
+  "futures-channel",
+  "futures-core",
+  "futures-util",
+- "h2 0.4.12",
++ "h2 0.4.13",
+  "http 1.4.0",
+  "http-body 1.0.1",
+  "http-body-util",
+@@ -8630,18 +8206,22 @@ dependencies = [
+  "percent-encoding",
+  "pin-project-lite",
+  "quinn",
+- "rustls 0.23.35",
++ "rustls 0.23.36",
+  "rustls-pki-types",
+  "rustls-platform-verifier",
++ "serde",
++ "serde_json",
+  "sync_wrapper 1.0.2",
+  "tokio",
+  "tokio-rustls 0.26.4",
++ "tokio-util",
+  "tower",
+  "tower-http",
+  "tower-service",
+  "url",
+  "wasm-bindgen",
+  "wasm-bindgen-futures",
++ "wasm-streams",
+  "web-sys",
+ ]
+ 
+@@ -8672,27 +8252,26 @@ dependencies = [
+ 
+ [[package]]
+ name = "rfd"
+-version = "0.15.4"
++version = "0.16.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "ef2bee61e6cffa4635c72d7d81a84294e28f0930db0ddcb0f66d10244674ebed"
++checksum = "a15ad77d9e70a92437d8f74c35d99b4e4691128df018833e99f90bcd36152672"
+ dependencies = [
+- "ashpd",
+- "block2 0.6.2",
++ "block2",
+  "dispatch2",
+  "glib-sys",
   "gobject-sys",
   "gtk-sys",
   "js-sys",
@@ -2547,7 +3730,111 @@ index 6ee5075ea..291e43241 100644
   "raw-window-handle",
   "wasm-bindgen",
   "wasm-bindgen-futures",
-@@ -8702,19 +8630,6 @@ dependencies = [
+  "web-sys",
+- "windows-sys 0.59.0",
++ "windows-sys 0.60.2",
+ ]
+ 
+ [[package]]
+@@ -8703,7 +8282,7 @@ checksum = "a4689e6c2294d81e88dc6261c768b63bc4fcdb852be6d1352498b114f61383b7"
+ dependencies = [
+  "cc",
+  "cfg-if",
+- "getrandom 0.2.16",
++ "getrandom 0.2.17",
+  "libc",
+  "untrusted",
+  "windows-sys 0.52.0",
+@@ -8711,9 +8290,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "rkyv"
+-version = "0.7.45"
++version = "0.7.46"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "9008cd6385b9e161d8229e1f6549dd23c3d022f132a2ea37ac3a10ac4935779b"
++checksum = "2297bf9c81a3f0dc96bc9521370b88f054168c29826a75e89c55ff196e7ed6a1"
+ dependencies = [
+  "bitvec",
+  "bytecheck",
+@@ -8729,9 +8308,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "rkyv_derive"
+-version = "0.7.45"
++version = "0.7.46"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "503d1d27590a2b0a3a4ca4c94755aa2875657196ecbf401a42eff41d7de532c0"
++checksum = "84d7b42d4b8d06048d3ac8db0eb31bcb942cbeb709f0b5f2b2ebde398d3038f5"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+@@ -8751,10 +8330,10 @@ dependencies = [
+  "paste",
+  "pin-project-lite",
+  "rmcp-macros",
+- "schemars 1.2.0",
++ "schemars 1.2.1",
+  "serde",
+  "serde_json",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "tokio",
+  "tokio-util",
+  "tracing",
+@@ -8770,7 +8349,17 @@ dependencies = [
+  "proc-macro2",
+  "quote",
+  "serde_json",
+- "syn 2.0.112",
++ "syn 2.0.114",
++]
++
++[[package]]
++name = "rsqlite-vfs"
++version = "0.1.0"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "a8a1f2315036ef6b1fbacd1972e8ee7688030b0a2121edfc2a6550febd41574d"
++dependencies = [
++ "hashbrown 0.16.1",
++ "thiserror 2.0.18",
+ ]
+ 
+ [[package]]
+@@ -8798,7 +8387,7 @@ dependencies = [
+  "regex",
+  "relative-path",
+  "rustc_version",
+- "syn 2.0.112",
++ "syn 2.0.114",
+  "unicode-ident",
+ ]
+ 
+@@ -8830,9 +8419,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "rust_decimal"
+-version = "1.39.0"
++version = "1.40.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "35affe401787a9bd846712274d97654355d21b2a2c092a3139aabe31e9022282"
++checksum = "61f703d19852dbf87cbc513643fa81428361eb6940f1ac14fd58155d295a3eb0"
+ dependencies = [
+  "arrayvec",
+  "borsh",
+@@ -8846,9 +8435,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "rustc-demangle"
+-version = "0.1.26"
++version = "0.1.27"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "56f7d92ca342cea22a06f2121d944b4fd82af56988c270852495420f961d4ace"
++checksum = "b50b8869d9fc858ce7266cce0194bd74df58b9d0e3f6df3a9fc8eb470d95c09d"
+ 
+ [[package]]
+ name = "rustc-hash"
+@@ -8865,19 +8454,6 @@ dependencies = [
   "semver",
  ]
  
@@ -2566,8 +3853,8 @@ index 6ee5075ea..291e43241 100644
 -
  [[package]]
  name = "rustix"
- version = "1.1.2"
-@@ -8724,7 +8639,7 @@ dependencies = [
+ version = "1.1.3"
+@@ -8887,7 +8463,7 @@ dependencies = [
   "bitflags 2.10.0",
   "errno",
   "libc",
@@ -2576,67 +3863,250 @@ index 6ee5075ea..291e43241 100644
   "windows-sys 0.61.2",
  ]
  
-@@ -8777,9 +8692,9 @@ dependencies = [
+@@ -8905,26 +8481,26 @@ dependencies = [
+ 
+ [[package]]
+ name = "rustls"
+-version = "0.23.35"
++version = "0.23.36"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "533f54bc6a7d4f647e46ad909549eda97bf5afc1585190ef692b4286b198bd8f"
++checksum = "c665f33d38cea657d9614f766881e4d510e0eda4239891eea56b4cadcf01801b"
+ dependencies = [
+  "aws-lc-rs",
+  "once_cell",
+  "ring",
+  "rustls-pki-types",
+- "rustls-webpki 0.103.8",
++ "rustls-webpki 0.103.9",
+  "subtle",
+  "zeroize",
+ ]
+ 
+ [[package]]
+ name = "rustls-native-certs"
+-version = "0.8.2"
++version = "0.8.3"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "9980d917ebb0c0536119ba501e90834767bffc3d60641457fd84a1f3fd337923"
++checksum = "612460d5f7bea540c490b2b6395d8e34a953e52b491accd6c86c8164c5932a63"
+ dependencies = [
+- "openssl-probe",
++ "openssl-probe 0.2.1",
+  "rustls-pki-types",
+  "schannel",
+  "security-framework 3.5.1",
+@@ -8941,9 +8517,9 @@ dependencies = [
  
  [[package]]
  name = "rustls-pki-types"
 -version = "1.13.1"
-+version = "1.13.2"
++version = "1.14.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
 -checksum = "708c0f9d5f54ba0272468c1d306a52c495b31fa155e91bc25371e6df7996908c"
-+checksum = "21e6f2ab2928ca4291b86736a8bd920a277a399bba1589409d72154ff87c1282"
++checksum = "be040f8b0a225e40375822a563fa9524378b9d63112f53e19ffff34df5d33fdd"
  dependencies = [
   "web-time",
   "zeroize",
-@@ -8814,9 +8729,9 @@ checksum = "b39cdef0fa800fc44525c84ccb54a029961a8215f9619753635a9c0d2538d46d"
+@@ -8960,10 +8536,10 @@ dependencies = [
+  "jni",
+  "log",
+  "once_cell",
+- "rustls 0.23.35",
++ "rustls 0.23.36",
+  "rustls-native-certs",
+  "rustls-platform-verifier-android",
+- "rustls-webpki 0.103.8",
++ "rustls-webpki 0.103.9",
+  "security-framework 3.5.1",
+  "security-framework-sys",
+  "webpki-root-certs",
+@@ -8988,9 +8564,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "rustls-webpki"
+-version = "0.103.8"
++version = "0.103.9"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "2ffdfa2f5286e2247234e03f680868ac2815974dc39e00ea15adc445d0aafe52"
++checksum = "d7df23109aa6c1567d1c575b9952556388da57401e4ace1d15f79eedad0d8f53"
+ dependencies = [
+  "aws-lc-rs",
+  "ring",
+@@ -9006,9 +8582,9 @@ checksum = "b39cdef0fa800fc44525c84ccb54a029961a8215f9619753635a9c0d2538d46d"
  
  [[package]]
  name = "ryu"
 -version = "1.0.20"
-+version = "1.0.21"
++version = "1.0.22"
  source = "registry+https://github.com/rust-lang/crates.io-index"
 -checksum = "28d3b2b1366ec20994f1fd18c3c594f05c5dd4bc44d8bb0c1c632c8d6829481f"
-+checksum = "62049b2877bf12821e8f9ad256ee38fdc31db7387ec2d3b3f403024de2034aea"
++checksum = "a50f4cf475b65d88e057964e0e9bb1f0aa9bbb2036dc65c64596b42932536984"
  
  [[package]]
  name = "same-file"
-@@ -9103,9 +9018,9 @@ dependencies = [
+@@ -9066,14 +8642,14 @@ dependencies = [
  
  [[package]]
- name = "serde_json"
--version = "1.0.145"
-+version = "1.0.146"
+ name = "schemars"
+-version = "1.2.0"
++version = "1.2.1"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "402a6f66d8c709116cf22f558eab210f5a50187f702eb4d7e5ef38d9a7f1c79c"
-+checksum = "217ca874ae0207aac254aa02c957ded05585a90892cc8d87f9e5fa49669dadd8"
+-checksum = "54e910108742c57a770f492731f99be216a52fadd361b06c8fb59d74ccc267d2"
++checksum = "a2b42f36aa1cd011945615b92222f6bf73c599a102a300334cd7f8dbeec726cc"
  dependencies = [
-  "indexmap 2.12.1",
-  "itoa",
-@@ -9170,9 +9085,9 @@ dependencies = [
+  "chrono",
+  "dyn-clone",
+  "ref-cast",
+- "schemars_derive 1.2.0",
++ "schemars_derive 1.2.1",
+  "serde",
+  "serde_json",
+ ]
+@@ -9087,27 +8663,21 @@ dependencies = [
+  "proc-macro2",
+  "quote",
+  "serde_derive_internals",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
  
  [[package]]
- name = "serde_spanned"
--version = "1.0.3"
-+version = "1.0.4"
+ name = "schemars_derive"
+-version = "1.2.0"
++version = "1.2.1"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "4908ad288c5035a8eb12cfdf0d49270def0a268ee162b75eeee0f85d155a7c45"
++checksum = "7d115b50f4aaeea07e79c1912f645c7513d81715d0420f8bc77a18c6260b307f"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+  "serde_derive_internals",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+-[[package]]
+-name = "scoped-tls"
+-version = "1.0.1"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "e1cf6437eb19a8f4a6cc0f7dca544973b0b78843adbfeb3683d1a94a0024a294"
+-
+ [[package]]
+ name = "scopeguard"
+ version = "1.2.0"
+@@ -9283,7 +8853,7 @@ checksum = "d540f220d3187173da220f885ab66608367b6574e925011a9353e4badda91d79"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -9294,16 +8864,16 @@ checksum = "18d26a20a969b9e3fdf2fc2d9f21eda6c40e2de84c9408bb5d3b05d499aae711"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+ name = "serde_json"
+-version = "1.0.148"
++version = "1.0.149"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "e24345aa0fe688594e73770a5f6d1b216508b4f93484c0026d521acd30134392"
-+checksum = "f8bbf91e5a4d6315eee45e704372590b30e260ee83af6639d64557f51b067776"
+-checksum = "3084b546a1dd6289475996f182a22aba973866ea8e8b02c51d9f46b1336a22da"
++checksum = "83fc039473c5595ace860d8c4fafa220ff474b3fc6bfdb4293327f1a37e94d86"
  dependencies = [
+- "indexmap 2.12.1",
++ "indexmap 2.13.0",
+  "itoa",
+  "memchr",
+  "serde",
+@@ -9352,7 +8922,7 @@ checksum = "175ee3e80ae9982737ca543e96133087cbd9a485eecc3bc4de9c1a37b47ea59c"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -9395,9 +8965,9 @@ dependencies = [
+  "chrono",
+  "hex",
+  "indexmap 1.9.3",
+- "indexmap 2.12.1",
++ "indexmap 2.13.0",
+  "schemars 0.9.0",
+- "schemars 1.2.0",
++ "schemars 1.2.1",
   "serde_core",
+  "serde_json",
+  "serde_with_macros",
+@@ -9413,16 +8983,17 @@ dependencies = [
+  "darling 0.21.3",
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
  ]
-@@ -9342,9 +9257,9 @@ dependencies = [
  
  [[package]]
- name = "shell-words"
--version = "1.1.0"
-+version = "1.1.1"
+ name = "serial_test"
+-version = "3.2.0"
++version = "3.3.1"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "1b258109f244e1d6891bf1053a55d63a5cd4f8f4c30cf9a1280989f80e7a1fa9"
++checksum = "0d0b343e184fc3b7bb44dff0705fffcf4b3756ba6aff420dddd8b24ca145e555"
+ dependencies = [
+- "futures",
++ "futures-executor",
++ "futures-util",
+  "log",
+  "once_cell",
+  "parking_lot",
+@@ -9432,13 +9003,13 @@ dependencies = [
+ 
+ [[package]]
+ name = "serial_test_derive"
+-version = "3.2.0"
++version = "3.3.1"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "24188a676b6ae68c3b2cb3a01be17fbf7240ce009799bb56d5b1409051e78fde"
-+checksum = "dc6fe69c597f9c37bfeeeeeb33da3530379845f10be461a66d16d03eca2ded77"
+-checksum = "5d69265a08751de7844521fd15003ae0a888e035773ba05695c5c759a6f89eef"
++checksum = "6f50427f258fb77356e4cd4aa0e87e2bd2c66dbcee41dc405282cae2bfc26c83"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -9460,7 +9031,7 @@ checksum = "772ee033c0916d670af7860b6e1ef7d658a4629a6d0b4c8c3e67f09b3765b75d"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
  
  [[package]]
- name = "shellexpand"
-@@ -9404,9 +9319,9 @@ dependencies = [
+@@ -9569,9 +9140,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "signal-hook"
+-version = "0.4.1"
++version = "0.4.3"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "2a37d01603c37b5466f808de79f845c7116049b0579adb70a6b7d47c1fa3a952"
++checksum = "3b57709da74f9ff9f4a27dce9526eec25ca8407c45a7887243b031a58935fb8e"
+ dependencies = [
+  "libc",
+  "signal-hook-registry",
+@@ -9600,9 +9171,9 @@ dependencies = [
  
  [[package]]
  name = "simd-adler32"
@@ -2648,7 +4118,51 @@ index 6ee5075ea..291e43241 100644
  
  [[package]]
  name = "simdutf8"
-@@ -9506,24 +9421,24 @@ dependencies = [
+@@ -9624,15 +9195,15 @@ checksum = "38b58827f4464d87d377d175e90bf58eb00fd8716ff0a62f80356b5e61555d0d"
+ 
+ [[package]]
+ name = "siphasher"
+-version = "1.0.1"
++version = "1.0.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "56199f7ddabf13fe5074ce809e7d3f42b42ae711800501b5b16ea82ad029c39d"
++checksum = "b2aa850e253778c88a04c3d7323b043aeda9d3e30d5971937c1855769763678e"
+ 
+ [[package]]
+ name = "slab"
+-version = "0.4.11"
++version = "0.4.12"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "7a2ae44ef20feb57a68b23d846850f861394c2e02dc425a50098ae8c90267589"
++checksum = "0c790de23124f9ab44544d7ac05d60440adc586479ce501c1d6d7da3cd8c9cf5"
+ 
+ [[package]]
+ name = "smallvec"
+@@ -9645,9 +9216,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "snapbox"
+-version = "0.6.23"
++version = "0.6.24"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "96fa1ce81be900d083b30ec2d481e6658c2acfaa2cfc7be45ccc2cc1b820edb3"
++checksum = "6c1abc378119f77310836665f8523018532cf7e3faeb3b10b01da5a7321bf8e1"
+ dependencies = [
+  "anstream",
+  "anstyle",
+@@ -9680,9 +9251,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "socket2"
+-version = "0.6.1"
++version = "0.6.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "17129e116933cf371d018bb80ae557e889637989d8638274fb25622827b03881"
++checksum = "86f4aa3ad99f2088c990dfa82d367e19cb29268ed67c574d10d0a4bfe71f07e0"
+ dependencies = [
+  "libc",
+  "windows-sys 0.60.2",
+@@ -9690,24 +9261,24 @@ dependencies = [
  
  [[package]]
  name = "softbuffer"
@@ -2661,7 +4175,7 @@ index 6ee5075ea..291e43241 100644
   "bytemuck",
 - "cfg_aliases",
 - "core-graphics",
-- "foreign-types",
+- "foreign-types 0.5.0",
   "js-sys",
 - "log",
 - "objc2 0.5.2",
@@ -2684,29 +4198,92 @@ index 6ee5075ea..291e43241 100644
  ]
  
  [[package]]
-@@ -9563,17 +9478,15 @@ dependencies = [
+@@ -9747,14 +9318,13 @@ dependencies = [
  
  [[package]]
  name = "sqlite-wasm-rs"
--version = "0.4.6"
-+version = "0.5.1"
+-version = "0.5.1"
++version = "0.5.2"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "54e4348c16a3d2e2a45437eff67efc5462b60443de76f61b5d0ed9111c626d9d"
-+checksum = "05e98301bf8b0540c7de45ecd760539b9c62f5772aed172f08efba597c11cd5d"
+-checksum = "05e98301bf8b0540c7de45ecd760539b9c62f5772aed172f08efba597c11cd5d"
++checksum = "2f4206ed3a67690b9c29b77d728f6acc3ce78f16bf846d83c94f76400320181b"
  dependencies = [
-+ "cc",
-+ "hashbrown 0.16.1",
+  "cc",
+- "hashbrown 0.16.1",
   "js-sys",
-- "once_cell",
-  "thiserror 2.0.17",
-- "tokio",
+- "thiserror 2.0.17",
++ "rsqlite-vfs",
   "wasm-bindgen",
-- "wasm-bindgen-futures",
-- "web-sys",
+ ]
+ 
+@@ -9819,7 +9389,7 @@ dependencies = [
+  "heck 0.5.0",
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
  ]
  
  [[package]]
-@@ -9790,7 +9703,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -9871,9 +9441,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "syn"
+-version = "2.0.112"
++version = "2.0.114"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "21f182278bf2d2bcb3c88b1b08a37df029d71ce3d3ae26168e3c653b213b99d4"
++checksum = "d4d107df263a3013ef9b1879b0df87d706ff80f65a86ea879bd9c31f9b307c2a"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+@@ -9903,7 +9473,7 @@ checksum = "728a70f3dbaf5bab7f0c4b1ac8d7ae5ea60a4b5549c8a5914361c99147a709d2"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -9937,7 +9507,18 @@ checksum = "ba3a3adc5c275d719af8cb4272ea1c4a6d668a777f37e115f6d11ddbc1c8e0e7"
+ dependencies = [
+  "bitflags 1.3.2",
+  "core-foundation 0.9.4",
+- "system-configuration-sys",
++ "system-configuration-sys 0.5.0",
++]
++
++[[package]]
++name = "system-configuration"
++version = "0.7.0"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "a13f3d0daba03132c0aa9767f98351b3488edc2c100cda2d2ec2b04f3d8d3c8b"
++dependencies = [
++ "bitflags 2.10.0",
++ "core-foundation 0.9.4",
++ "system-configuration-sys 0.6.0",
+ ]
+ 
+ [[package]]
+@@ -9950,6 +9531,16 @@ dependencies = [
+  "libc",
+ ]
+ 
++[[package]]
++name = "system-configuration-sys"
++version = "0.6.0"
++source = "registry+https://github.com/rust-lang/crates.io-index"
++checksum = "8e1d1b10ced5ca923a1fcb8d03e96b8d3268065d724548c0211415ff6ac6bac4"
++dependencies = [
++ "core-foundation-sys",
++ "libc",
++]
++
+ [[package]]
+ name = "system-deps"
+ version = "6.2.2"
+@@ -9970,7 +9561,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "f3a753bdc39c07b192151523a3f77cd0394aa75413802c883a0f6f6a0e5ee2e7"
  dependencies = [
   "bitflags 2.10.0",
@@ -2715,7 +4292,7 @@ index 6ee5075ea..291e43241 100644
   "core-foundation 0.10.1",
   "core-graphics",
   "crossbeam-channel",
-@@ -9807,9 +9720,9 @@ dependencies = [
+@@ -9987,9 +9578,9 @@ dependencies = [
   "ndk",
   "ndk-context",
   "ndk-sys",
@@ -2727,88 +4304,235 @@ index 6ee5075ea..291e43241 100644
   "once_cell",
   "parking_lot",
   "raw-window-handle",
-@@ -9859,9 +9772,9 @@ checksum = "61c41af27dd6d1e27b1b16b489db798443478cef1f06a660c96db617ba5de3b1"
+@@ -10011,7 +9602,7 @@ checksum = "f4e16beb8b2ac17db28eab8bca40e62dbfbb34c0fcdc6d9826b11b7b5d047dfd"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -10039,9 +9630,9 @@ checksum = "61c41af27dd6d1e27b1b16b489db798443478cef1f06a660c96db617ba5de3b1"
+ 
+ [[package]]
+ name = "tauri"
+-version = "2.9.5"
++version = "2.10.1"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "8a3868da5508446a7cd08956d523ac3edf0a8bc20bf7e4038f9a95c2800d2033"
++checksum = "1025aa560c1eaa14ef96de5540cbe13ed6be1933ebe4398338c96bc370b807c6"
+ dependencies = [
+  "anyhow",
+  "bytes",
+@@ -10059,15 +9650,15 @@ dependencies = [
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
+- "reqwest 0.12.28",
++ "reqwest 0.13.1",
+  "serde",
+  "serde_json",
+  "serde_repr",
+@@ -10078,7 +9669,7 @@ dependencies = [
+  "tauri-runtime",
+  "tauri-runtime-wry",
+  "tauri-utils",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "tokio",
+  "tray-icon",
+  "url",
+@@ -10090,9 +9681,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "tauri-build"
+-version = "2.5.3"
++version = "2.5.4"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "17fcb8819fd16463512a12f531d44826ce566f486d7ccd211c9c8cebdaec4e08"
++checksum = "76809f63061c8b25537b87f46b8733b31397cf419706dc874e1602be6479ba90"
+ dependencies = [
+  "anyhow",
+  "cargo_toml",
+@@ -10106,15 +9697,15 @@ dependencies = [
+  "serde_json",
+  "tauri-utils",
+  "tauri-winres",
+- "toml 0.9.10+spec-1.1.0",
++ "toml 0.9.11+spec-1.1.0",
+  "walkdir",
+ ]
+ 
+ [[package]]
+ name = "tauri-codegen"
+-version = "2.5.2"
++version = "2.5.3"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "9fa9844cefcf99554a16e0a278156ae73b0d8680bbc0e2ad1e4287aadd8489cf"
++checksum = "8b2ebe49d690ccaea93aa81fff99277d4f445968f085ba13be67859151e9e4b8"
+ dependencies = [
+  "base64 0.22.1",
+  "brotli",
+@@ -10128,9 +9719,9 @@ dependencies = [
+  "serde",
+  "serde_json",
+  "sha2",
+- "syn 2.0.112",
++ "syn 2.0.114",
+  "tauri-utils",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "time",
+  "url",
+  "uuid",
+@@ -10139,23 +9730,23 @@ dependencies = [
  
  [[package]]
- name = "tauri"
--version = "2.9.4"
-+version = "2.9.5"
+ name = "tauri-macros"
+-version = "2.5.2"
++version = "2.5.3"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "3764a12f886d8245e66b7ee9b43ccc47883399be2019a61d80cf0f4117446fde"
++checksum = "1119f651b0187c686c0fc72c66bba311e560e1b5f61869086ce788d43be6cf41"
+ dependencies = [
+  "heck 0.5.0",
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+  "tauri-codegen",
+  "tauri-utils",
+ ]
+ 
+ [[package]]
+ name = "tauri-plugin"
+-version = "2.5.2"
++version = "2.5.3"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "15524fc7959bfcaa051ba6d0b3fb1ef18e978de2176c7c6acb977f7fd14d35c7"
-+checksum = "8a3868da5508446a7cd08956d523ac3edf0a8bc20bf7e4038f9a95c2800d2033"
+-checksum = "0e1d0a4860b7ff570c891e1d2a586bf1ede205ff858fbc305e0b5ae5d14c1377"
++checksum = "692a77abd8b8773e107a42ec0e05b767b8d2b7ece76ab36c6c3947e34df9f53f"
  dependencies = [
   "anyhow",
-  "bytes",
-@@ -9879,15 +9792,15 @@ dependencies = [
-  "log",
-  "mime",
-  "muda",
-- "objc2 0.6.3",
-+ "objc2",
-  "objc2-app-kit",
-- "objc2-foundation 0.3.2",
-+ "objc2-foundation",
-  "objc2-ui-kit",
-  "objc2-web-kit",
-  "percent-encoding",
-  "plist",
-  "raw-window-handle",
-- "reqwest 0.12.24",
-+ "reqwest 0.12.27",
+  "glob",
+@@ -10164,7 +9755,7 @@ dependencies = [
   "serde",
-  "serde_json",
-  "serde_repr",
-@@ -9926,7 +9839,7 @@ dependencies = [
   "serde_json",
   "tauri-utils",
-  "tauri-winres",
-- "toml 0.9.8",
-+ "toml 0.9.10+spec-1.1.0",
+- "toml 0.9.10+spec-1.1.0",
++ "toml 0.9.11+spec-1.1.0",
   "walkdir",
  ]
  
-@@ -9984,7 +9897,7 @@ dependencies = [
-  "serde",
+@@ -10180,14 +9771,14 @@ dependencies = [
   "serde_json",
-  "tauri-utils",
-- "toml 0.9.8",
-+ "toml 0.9.10+spec-1.1.0",
-  "walkdir",
+  "tauri",
+  "tauri-plugin",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
  ]
  
-@@ -10020,7 +9933,7 @@ dependencies = [
-  "thiserror 2.0.17",
+ [[package]]
+ name = "tauri-plugin-deep-link"
+-version = "2.4.5"
++version = "2.4.6"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "6e82759f7c7d51de3cbde51c04b3f2332de52436ed84541182cd8944b04e9e73"
++checksum = "444b091f24f2f6bdb4a305b54d3961f629c11861c685aceeea9a1972f89e43d5"
+ dependencies = [
+  "dunce",
+  "plist",
+@@ -10197,7 +9788,7 @@ dependencies = [
+  "tauri",
+  "tauri-plugin",
+  "tauri-utils",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
   "tracing",
   "url",
-- "windows-registry",
-+ "windows-registry 0.5.3",
-  "windows-result 0.3.4",
+  "windows-registry 0.5.3",
+@@ -10206,9 +9797,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "tauri-plugin-dialog"
+-version = "2.4.2"
++version = "2.6.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "313f8138692ddc4a2127c4c9607d616a46f5c042e77b3722450866da0aad2f19"
++checksum = "9204b425d9be8d12aa60c2a83a289cf7d1caae40f57f336ed1155b3a5c0e359b"
+ dependencies = [
+  "log",
+  "raw-window-handle",
+@@ -10218,15 +9809,15 @@ dependencies = [
+  "tauri",
+  "tauri-plugin",
+  "tauri-plugin-fs",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "url",
  ]
  
-@@ -10060,7 +9973,7 @@ dependencies = [
+ [[package]]
+ name = "tauri-plugin-fs"
+-version = "2.4.4"
++version = "2.4.5"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "47df422695255ecbe7bac7012440eddaeefd026656171eac9559f5243d3230d9"
++checksum = "ed390cc669f937afeb8b28032ce837bac8ea023d975a2e207375ec05afaf1804"
+ dependencies = [
+  "anyhow",
+  "dunce",
+@@ -10239,16 +9830,16 @@ dependencies = [
+  "tauri",
   "tauri-plugin",
   "tauri-utils",
-  "thiserror 2.0.17",
-- "toml 0.9.8",
-+ "toml 0.9.10+spec-1.1.0",
+- "thiserror 2.0.17",
+- "toml 0.9.10+spec-1.1.0",
++ "thiserror 2.0.18",
++ "toml 0.9.11+spec-1.1.0",
   "url",
  ]
  
-@@ -10071,11 +9984,11 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "c00685aceab12643cf024f712ab0448ba8fcadf86f2391d49d2e5aa732aacc70"
+ [[package]]
+ name = "tauri-plugin-http"
+-version = "2.5.4"
++version = "2.5.7"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "c00685aceab12643cf024f712ab0448ba8fcadf86f2391d49d2e5aa732aacc70"
++checksum = "d8f069451c4e87e7e2636b7f065a4c52866c4ce5e60e2d53fa1038edb6d184dc"
  dependencies = [
   "bytes",
-- "cookie_store",
-+ "cookie_store 0.21.1",
-  "data-url",
-  "http 1.4.0",
-  "regex",
-- "reqwest 0.12.24",
-+ "reqwest 0.12.27",
-  "schemars 0.8.22",
-  "serde",
-  "serde_json",
-@@ -10098,8 +10011,8 @@ dependencies = [
+  "cookie_store 0.21.1",
+@@ -10262,7 +9853,7 @@ dependencies = [
+  "tauri",
+  "tauri-plugin",
+  "tauri-plugin-fs",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "tokio",
+  "url",
+  "urlpattern",
+@@ -10270,23 +9861,23 @@ dependencies = [
+ 
+ [[package]]
+ name = "tauri-plugin-log"
+-version = "2.7.1"
++version = "2.8.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "d5709c792b8630290b5d9811a1f8fe983dd925fc87c7fc7f4923616458cd00b6"
++checksum = "7545bd67f070a4500432c826e2e0682146a1d6712aee22a2786490156b574d93"
+ dependencies = [
+  "android_logger",
   "byte-unit",
   "fern",
   "log",
@@ -2819,16 +4543,131 @@ index 6ee5075ea..291e43241 100644
   "serde",
   "serde_json",
   "serde_repr",
-@@ -10218,7 +10131,7 @@ dependencies = [
+  "swift-rs",
+  "tauri",
+  "tauri-plugin",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "time",
+ ]
+ 
+@@ -10305,7 +9896,7 @@ dependencies = [
+  "sys-locale",
+  "tauri",
+  "tauri-plugin",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+ ]
+ 
+ [[package]]
+@@ -10320,9 +9911,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "tauri-plugin-shell"
+-version = "2.3.3"
++version = "2.3.5"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "c374b6db45f2a8a304f0273a15080d98c70cde86178855fc24653ba657a1144c"
++checksum = "8457dbf9e2bab1edd8df22bb2c20857a59a9868e79cb3eac5ed639eec4d0c73b"
+ dependencies = [
+  "encoding_rs",
+  "log",
+@@ -10335,38 +9926,38 @@ dependencies = [
+  "shared_child",
+  "tauri",
+  "tauri-plugin",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "tokio",
+ ]
+ 
+ [[package]]
+ name = "tauri-plugin-single-instance"
+-version = "2.3.6"
++version = "2.3.7"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "dd707f8c86b4e3004e2c141fa24351f1909ba40ce1b8437e30d5ed5277dd3710"
++checksum = "acba6b5ca527a96cdfcc96ae09b09ccb91ddff5e33978ca6873b96ea16bb404c"
+ dependencies = [
+  "serde",
+  "serde_json",
+  "tauri",
+  "tauri-plugin-deep-link",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "tracing",
+  "windows-sys 0.60.2",
+- "zbus 5.12.0",
++ "zbus 5.13.2",
+ ]
+ 
+ [[package]]
+ name = "tauri-plugin-store"
+-version = "2.4.1"
++version = "2.4.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "59a77036340a97eb5bbe1b3209c31e5f27f75e6f92a52fd9dd4b211ef08bf310"
++checksum = "5ca1a8ff83c269b115e98726ffc13f9e548a10161544a92ad121d6d0a96e16ea"
+ dependencies = [
+  "dunce",
+  "serde",
+  "serde_json",
+  "tauri",
+  "tauri-plugin",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "tokio",
+  "tracing",
+ ]
+@@ -10384,9 +9975,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "tauri-plugin-updater"
+-version = "2.9.0"
++version = "2.10.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "27cbc31740f4d507712550694749572ec0e43bdd66992db7599b89fbfd6b167b"
++checksum = "3fe8e9bebd88fc222938ffdfbdcfa0307081423bd01e3252fc337d8bde81fc61"
+ dependencies = [
+  "base64 0.22.1",
+  "dirs 6.0.0",
+@@ -10398,7 +9989,8 @@ dependencies = [
   "minisign-verify",
   "osakit",
   "percent-encoding",
-- "reqwest 0.12.24",
-+ "reqwest 0.12.27",
+- "reqwest 0.12.28",
++ "reqwest 0.13.1",
++ "rustls 0.23.36",
   "semver",
   "serde",
   "serde_json",
-@@ -10260,7 +10173,7 @@ dependencies = [
+@@ -10406,7 +9998,7 @@ dependencies = [
+  "tauri",
+  "tauri-plugin",
+  "tempfile",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "time",
+  "tokio",
+  "url",
+@@ -10426,28 +10018,28 @@ dependencies = [
+  "serde_json",
+  "tauri",
+  "tauri-plugin",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+ ]
+ 
+ [[package]]
+ name = "tauri-runtime"
+-version = "2.9.2"
++version = "2.10.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "87f766fe9f3d1efc4b59b17e7a891ad5ed195fa8d23582abb02e6c9a01137892"
++checksum = "b885ffeac82b00f1f6fd292b6e5aabfa7435d537cef57d11e38a489956535651"
+ dependencies = [
+  "cookie",
+  "dpi",
   "gtk",
   "http 1.4.0",
   "jni",
@@ -2837,15 +4676,23 @@ index 6ee5075ea..291e43241 100644
   "objc2-ui-kit",
   "objc2-web-kit",
   "raw-window-handle",
-@@ -10276,17 +10189,17 @@ dependencies = [
+  "serde",
+  "serde_json",
+  "tauri-utils",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "url",
+  "webkit2gtk",
+  "webview2-com",
+@@ -10456,17 +10048,17 @@ dependencies = [
  
  [[package]]
  name = "tauri-runtime-wry"
--version = "2.9.2"
-+version = "2.9.3"
+-version = "2.9.3"
++version = "2.10.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "7950f3bde6bcca6655bc5e76d3d6ec587ceb81032851ab4ddbe1f508bdea2729"
-+checksum = "187a3f26f681bdf028f796ccf57cf478c1ee422c50128e5a0a6ebeb3f5910065"
+-checksum = "187a3f26f681bdf028f796ccf57cf478c1ee422c50128e5a0a6ebeb3f5910065"
++checksum = "5204682391625e867d16584fedc83fc292fb998814c9f7918605c789cd876314"
  dependencies = [
   "gtk",
   "http 1.4.0",
@@ -2859,43 +4706,144 @@ index 6ee5075ea..291e43241 100644
   "once_cell",
   "percent-encoding",
   "raw-window-handle",
-@@ -10332,7 +10245,7 @@ dependencies = [
+@@ -10483,9 +10075,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "tauri-utils"
+-version = "2.8.1"
++version = "2.8.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "76a423c51176eb3616ee9b516a9fa67fed5f0e78baaba680e44eb5dd2cc37490"
++checksum = "fcd169fccdff05eff2c1033210b9b94acd07a47e6fa9a3431cf09cfd4f01c87e"
+ dependencies = [
+  "anyhow",
+  "brotli",
+@@ -10511,8 +10103,8 @@ dependencies = [
+  "serde_json",
   "serde_with",
   "swift-rs",
-  "thiserror 2.0.17",
-- "toml 0.9.8",
-+ "toml 0.9.10+spec-1.1.0",
+- "thiserror 2.0.17",
+- "toml 0.9.10+spec-1.1.0",
++ "thiserror 2.0.18",
++ "toml 0.9.11+spec-1.1.0",
   "url",
   "urlpattern",
   "uuid",
-@@ -10347,7 +10260,7 @@ checksum = "1087b111fe2b005e42dbdc1990fc18593234238d47453b0c99b7de1c9ab2c1e0"
+@@ -10527,7 +10119,7 @@ checksum = "1087b111fe2b005e42dbdc1990fc18593234238d47453b0c99b7de1c9ab2c1e0"
  dependencies = [
   "dunce",
   "embed-resource",
-- "toml 0.9.8",
-+ "toml 0.9.10+spec-1.1.0",
+- "toml 0.9.10+spec-1.1.0",
++ "toml 0.9.11+spec-1.1.0",
  ]
  
  [[package]]
-@@ -10371,7 +10284,7 @@ dependencies = [
+@@ -10537,7 +10129,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "0b1e66e07de489fe43a46678dd0b8df65e0c973909df1b60ba33874e297ba9b9"
+ dependencies = [
+  "quick-xml 0.37.5",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "windows 0.61.3",
+  "windows-version",
+ ]
+@@ -10551,7 +10143,7 @@ dependencies = [
   "fastrand",
   "getrandom 0.3.4",
   "once_cell",
-- "rustix 1.1.2",
+- "rustix 1.1.3",
 + "rustix",
   "windows-sys 0.61.2",
  ]
  
-@@ -10401,7 +10314,7 @@ version = "0.4.3"
+@@ -10581,7 +10173,7 @@ version = "0.4.3"
  source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "60b8cb979cb11c32ce1603f8137b22262a9d131aaa5c37b5678025f22b8becd0"
  dependencies = [
-- "rustix 1.1.2",
+- "rustix 1.1.3",
 + "rustix",
   "windows-sys 0.60.2",
  ]
  
-@@ -10558,7 +10471,7 @@ checksum = "ff360e02eab121e0bc37a2d3b4d4dc622e6eda3a8e5253d5435ecf5bd4c68408"
+@@ -10611,11 +10203,11 @@ dependencies = [
+ 
+ [[package]]
+ name = "thiserror"
+-version = "2.0.17"
++version = "2.0.18"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "f63587ca0f12b72a0600bcba1d40081f830876000bb46dd2337a3051618f4fc8"
++checksum = "4288b5bcbc7920c07a1149a35cf9590a2aa808e0bc1eafaade0b80947865fbc4"
+ dependencies = [
+- "thiserror-impl 2.0.17",
++ "thiserror-impl 2.0.18",
+ ]
+ 
+ [[package]]
+@@ -10626,18 +10218,18 @@ checksum = "4fee6c4efc90059e10f81e6d42c60a18f76588c3d74cb83a0b242a2b6c7504c1"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+ name = "thiserror-impl"
+-version = "2.0.17"
++version = "2.0.18"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "3ff15c8ecd7de3849db632e14d18d2571fa09dfc5ed93479bc4485c7a517c913"
++checksum = "ebc4ee7f67670e9b64d05fa4253e753e016c6c95ff35b89b7941d6b856dec1d5"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -10665,9 +10257,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "time"
+-version = "0.3.44"
++version = "0.3.46"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "91e7d9e3bb61134e77bde20dd4825b97c010155709965fedf0f49bb138e52a9d"
++checksum = "9da98b7d9b7dad93488a84b8248efc35352b0b2657397d4167e7ad67e5d535e5"
+ dependencies = [
+  "deranged",
+  "itoa",
+@@ -10675,22 +10267,22 @@ dependencies = [
+  "num-conv",
+  "num_threads",
+  "powerfmt",
+- "serde",
++ "serde_core",
+  "time-core",
+  "time-macros",
+ ]
+ 
+ [[package]]
+ name = "time-core"
+-version = "0.1.6"
++version = "0.1.8"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "40868e7c1d2f0b8d73e4a8c7f0ff63af4f6d19be117e90bd73eb1d62cf831c6b"
++checksum = "7694e1cfe791f8d31026952abf09c69ca6f6fa4e1a1229e18988f06a04a12dca"
+ 
+ [[package]]
+ name = "time-macros"
+-version = "0.2.24"
++version = "0.2.26"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "30cfb0125f12d9c277f35663a0a33f8c30190f4e4574868a330595412d34ebf3"
++checksum = "78cc610bac2dcee56805c99642447d4c5dbde4d01f752ffea0199aee1f601dc4"
+ dependencies = [
+  "num-conv",
+  "time-core",
+@@ -10738,11 +10330,11 @@ checksum = "72a2903cd7736441aac9df9d7688bd0ce48edccaadf181c3b90be801e81d3d86"
  dependencies = [
   "bytes",
   "libc",
@@ -2904,38 +4852,85 @@ index 6ee5075ea..291e43241 100644
   "parking_lot",
   "pin-project-lite",
   "signal-hook-registry",
-@@ -10649,14 +10562,14 @@ dependencies = [
+- "socket2 0.6.1",
++ "socket2 0.6.2",
+  "tokio-macros",
+  "tracing",
+  "windows-sys 0.61.2",
+@@ -10756,7 +10348,7 @@ checksum = "af407857209536a95c8e56f8231ef2c2e2aff839b22e07a1ffcbc617e9db9fa5"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
  
  [[package]]
- name = "toml"
--version = "0.9.8"
-+version = "0.9.10+spec-1.1.0"
+@@ -10785,15 +10377,15 @@ version = "0.26.4"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "f0dc8b1fb61449e27716ec0e1bdf0f6b8f3e8f6b05391e8497b8b6d7804ea6d8"
-+checksum = "0825052159284a1a8b4d6c0c86cbc801f2da5afd2b225fa548c72f2e74002f48"
+ checksum = "1729aa945f29d91ba541258c8df89027d5792d85a8841fb65e8bf0f4ede4ef61"
  dependencies = [
-  "indexmap 2.12.1",
-  "serde_core",
-- "serde_spanned 1.0.3",
-- "toml_datetime 0.7.3",
-+ "serde_spanned 1.0.4",
-+ "toml_datetime 0.7.5+spec-1.1.0",
-  "toml_parser",
-  "toml_writer",
-  "winnow 0.7.14",
-@@ -10673,9 +10586,9 @@ dependencies = [
+- "rustls 0.23.35",
++ "rustls 0.23.36",
+  "tokio",
+ ]
+ 
+ [[package]]
+ name = "tokio-stream"
+-version = "0.1.17"
++version = "0.1.18"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "eca58d7bba4a75707817a2c44174253f9236b2d5fbd055602e9d5c07c139a047"
++checksum = "32da49809aab5c3bc678af03902d4ccddea2a87d028d86392a4b1560c6906c70"
+ dependencies = [
+  "futures-core",
+  "pin-project-lite",
+@@ -10814,9 +10406,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "tokio-util"
+-version = "0.7.17"
++version = "0.7.18"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "2efa149fe76073d6e8fd97ef4f4eca7b67f599660115591483572e406e165594"
++checksum = "9ae9cec805b01e8fc3fd2fe289f89149a9b66dd16786abd8b19cfa7b48cb0098"
+ dependencies = [
+  "bytes",
+  "futures-core",
+@@ -10839,11 +10431,11 @@ dependencies = [
  
  [[package]]
- name = "toml_datetime"
--version = "0.7.3"
-+version = "0.7.5+spec-1.1.0"
+ name = "toml"
+-version = "0.9.10+spec-1.1.0"
++version = "0.9.11+spec-1.1.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "f2cdb639ebbc97961c51720f858597f7f24c4fc295327923af55b74c3c724533"
-+checksum = "92e1cfed4a3038bc5a127e35a2d360f145e1f4b971b551a2ba5fd7aedf7e1347"
+-checksum = "0825052159284a1a8b4d6c0c86cbc801f2da5afd2b225fa548c72f2e74002f48"
++checksum = "f3afc9a848309fe1aaffaed6e1546a7a14de1f935dc9d89d32afd9a44bab7c46"
  dependencies = [
+- "indexmap 2.12.1",
++ "indexmap 2.13.0",
   "serde_core",
+  "serde_spanned 1.0.4",
+  "toml_datetime 0.7.5+spec-1.1.0",
+@@ -10876,7 +10468,7 @@ version = "0.19.15"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "1b5bb770da30e5cbfde35a2d7b9b8a2c4b8ef89548a7a6aeab5c9a576e3e7421"
+ dependencies = [
+- "indexmap 2.12.1",
++ "indexmap 2.13.0",
+  "toml_datetime 0.6.3",
+  "winnow 0.5.40",
  ]
-@@ -10706,30 +10619,30 @@ dependencies = [
+@@ -10887,7 +10479,7 @@ version = "0.20.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "396e4d48bbb2b7554c944bde63101b5ae446cff6ec4a24227428f15eb72ef338"
+ dependencies = [
+- "indexmap 2.12.1",
++ "indexmap 2.13.0",
+  "serde",
+  "serde_spanned 0.6.9",
+  "toml_datetime 0.6.3",
+@@ -10896,11 +10488,11 @@ dependencies = [
  
  [[package]]
  name = "toml_edit"
@@ -2945,71 +4940,113 @@ index 6ee5075ea..291e43241 100644
 -checksum = "6485ef6d0d9b5d0ec17244ff7eb05310113c3f316f2d14200d4de56b3cb98f8d"
 +checksum = "84c8b9f757e028cee9fa244aea147aab2a9ec09d5325a9b01e0a49730c2b5269"
  dependencies = [
-  "indexmap 2.12.1",
-- "toml_datetime 0.7.3",
-+ "toml_datetime 0.7.5+spec-1.1.0",
+- "indexmap 2.12.1",
++ "indexmap 2.13.0",
+  "toml_datetime 0.7.5+spec-1.1.0",
   "toml_parser",
   "winnow 0.7.14",
- ]
+@@ -10923,15 +10515,15 @@ checksum = "ab16f14aed21ee8bfd8ec22513f7287cd4a91aa92e44edfe2c17ddd004e92607"
  
  [[package]]
- name = "toml_parser"
--version = "1.0.4"
-+version = "1.0.6+spec-1.1.0"
+ name = "tonic"
+-version = "0.14.2"
++version = "0.14.3"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "c0cbe268d35bdb4bb5a56a2de88d0ad0eb70af5384a99d648cd4b3d04039800e"
-+checksum = "a3198b4b0a8e11f09dd03e133c0280504d0801269e9afa46362ffde1cbeebf44"
+-checksum = "eb7613188ce9f7df5bfe185db26c5814347d110db17920415cf2fbcad85e7203"
++checksum = "a286e33f82f8a1ee2df63f4fa35c0becf4a85a0cb03091a15fd7bf0b402dc94a"
  dependencies = [
-  "winnow 0.7.14",
- ]
+  "async-trait",
+  "axum",
+  "base64 0.22.1",
+  "bytes",
+- "h2 0.4.12",
++ "h2 0.4.13",
+  "http 1.4.0",
+  "http-body 1.0.1",
+  "http-body-util",
+@@ -10940,7 +10532,7 @@ dependencies = [
+  "hyper-util",
+  "percent-encoding",
+  "pin-project",
+- "socket2 0.6.1",
++ "socket2 0.6.2",
+  "sync_wrapper 1.0.2",
+  "tokio",
+  "tokio-stream",
+@@ -10952,9 +10544,9 @@ dependencies = [
  
  [[package]]
- name = "toml_writer"
--version = "1.0.4"
-+version = "1.0.6+spec-1.1.0"
+ name = "tonic-prost"
+-version = "0.14.2"
++version = "0.14.3"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "df8b2b54733674ad286d16267dcfc7a71ed5c776e4ac7aa3c3e2561f7c637bf2"
-+checksum = "ab16f14aed21ee8bfd8ec22513f7287cd4a91aa92e44edfe2c17ddd004e92607"
- 
- [[package]]
- name = "tonic"
-@@ -10792,9 +10705,9 @@ dependencies = [
+-checksum = "66bd50ad6ce1252d87ef024b3d64fe4c3cf54a86fb9ef4c631fdd0ded7aeaa67"
++checksum = "d6c55a2d6a14174563de34409c9f92ff981d006f56da9c6ecd40d9d4a31500b0"
+ dependencies = [
+  "bytes",
+  "prost",
+@@ -10963,13 +10555,13 @@ dependencies = [
  
  [[package]]
- name = "tower-http"
--version = "0.6.7"
-+version = "0.6.8"
+ name = "tower"
+-version = "0.5.2"
++version = "0.5.3"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "9cf146f99d442e8e68e585f5d798ccd3cad9a7835b917e09728880a862706456"
-+checksum = "d4e6559d53cc268e5031cd8429d05415bc4cb4aefc4aa5d6cc35fbf5b924a1f8"
+-checksum = "d039ad9159c98b70ecfd540b2573b97f7f52c3e8d9f8ad57a24b916a536975f9"
++checksum = "ebe5ef63511595f1344e2d5cfa636d973292adc0eec1f0ad45fae9f0851ab1d4"
  dependencies = [
-  "bitflags 2.10.0",
-  "bytes",
-@@ -10822,9 +10735,9 @@ checksum = "8df9b6e13f2d32c91b9bd719c00d1958837bc7dec474d94952798cc8e69eeec3"
+  "futures-core",
+  "futures-util",
+- "indexmap 2.12.1",
++ "indexmap 2.13.0",
+  "pin-project-lite",
+  "slab",
+  "sync_wrapper 1.0.2",
+@@ -11029,7 +10621,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "786d480bce6247ab75f005b14ae1624ad978d3029d9113f0a22fa1ac773faeaf"
+ dependencies = [
+  "crossbeam-channel",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "time",
+  "tracing-subscriber",
+ ]
+@@ -11042,7 +10634,7 @@ checksum = "7490cfa5ec963746568740651ac6781f701c9c5ea257c58e057f3ba8cf69e8da"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -11057,12 +10649,12 @@ dependencies = [
  
  [[package]]
- name = "tracing"
--version = "0.1.43"
-+version = "0.1.44"
+ name = "tracing-forest"
+-version = "0.3.0"
++version = "0.3.1"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "2d15d90a0b5c19378952d479dc858407149d7bb45a14de0142f6c534b16fc647"
-+checksum = "63e71662fa4b2a2c3a26f570f037eb95bb1f85397f3cd8076caed2f026a6d100"
+-checksum = "92bdb3c949c9e81b71f78ba782f956b896019d82cc2f31025d21e04adab4d695"
++checksum = "f09cb459317a3811f76644334473239d696cd8efc606963ae7d1c308cead3b74"
  dependencies = [
-  "log",
-  "pin-project-lite",
-@@ -10857,9 +10770,9 @@ dependencies = [
+  "smallvec",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "tracing",
+  "tracing-subscriber",
+ ]
+@@ -11098,23 +10690,23 @@ dependencies = [
  
  [[package]]
- name = "tracing-core"
--version = "0.1.35"
-+version = "0.1.36"
+ name = "tray-icon"
+-version = "0.21.2"
++version = "0.21.3"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "7a04e24fab5c89c6a36eb8558c9656f30d81de51dfa4d3b45f26b21d61fa0a6c"
-+checksum = "db97caf9d906fbde555dd62fa95ddba9eecfd14cb388e4f491a66d74cd5fb79a"
+-checksum = "e3d5572781bee8e3f994d7467084e1b1fd7a93ce66bd480f8156ba89dee55a2b"
++checksum = "a5e85aa143ceb072062fc4d6356c1b520a51d636e7bc8e77ec94be3608e5e80c"
  dependencies = [
-  "once_cell",
-  "valuable",
-@@ -10916,11 +10829,11 @@ dependencies = [
+  "crossbeam-channel",
   "dirs 6.0.0",
   "libappindicator",
   "muda",
@@ -3023,109 +5060,330 @@ index 6ee5075ea..291e43241 100644
   "once_cell",
   "png 0.17.16",
   "serde",
-@@ -11092,9 +11005,9 @@ checksum = "f6ccf251212114b54433ec949fd6a7841275f9ada20dddd2f29e9ceea4501493"
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "windows-sys 0.60.2",
+ ]
+ 
+@@ -11141,7 +10733,7 @@ version = "11.1.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+ checksum = "4994acea2522cd2b3b85c1d9529a55991e3ad5e25cdcd3de9d505972c4379424"
+ dependencies = [
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "ts-rs-macros",
+ ]
+ 
+@@ -11153,7 +10745,7 @@ checksum = "ee6ff59666c9cbaec3533964505d39154dc4e0a56151fdea30a09ed0301f62e2"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+  "termcolor",
+ ]
+ 
+@@ -11170,7 +10762,7 @@ dependencies = [
+  "log",
+  "rand 0.9.2",
+  "sha1",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "utf-8",
+ ]
+ 
+@@ -11249,9 +10841,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "unicase"
+-version = "2.8.1"
++version = "2.9.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "75b844d17643ee918803943289730bec8aac480150456169e647ed0b576ba539"
++checksum = "dbc4bc3a9f746d862c45cb89d705aa10f187bb96c76001afab07a0d35ce60142"
+ 
+ [[package]]
+ name = "unicode-bom"
+@@ -11294,14 +10886,15 @@ checksum = "8ecb6da28b8a351d773b68d5825ac39017e680750f980f3a1a85cd8dd28a47c1"
+ 
+ [[package]]
+ name = "url"
+-version = "2.5.7"
++version = "2.5.8"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "08bc136a29a3d1758e07a9cca267be308aeebf5cfd5a10f3f67ab2097683ef5b"
++checksum = "ff67a8a4397373c3ef660812acab3268222035010ab8680ec4215f38ba3d0eed"
+ dependencies = [
+  "form_urlencoded",
+  "idna",
+  "percent-encoding",
+  "serde",
++ "serde_derive",
+ ]
  
  [[package]]
- name = "unicode-width"
--version = "0.2.0"
-+version = "0.2.2"
+@@ -11342,9 +10935,9 @@ checksum = "06abde3611657adf66d383f00b093d7faecc7fa57071cce2578660c9f1010821"
+ 
+ [[package]]
+ name = "uuid"
+-version = "1.19.0"
++version = "1.20.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "1fc81956842c57dac11422a97c3b8195a1ff727f06e85c84ed2e8aa277c9a0fd"
-+checksum = "b4ac048d71ede7ee76d585517add45da530660ef4390e49b098733c6e897f254"
+-checksum = "e2e054861b4bd027cd373e18e8d8d8e6548085000e41290d95ce0c373a654b4a"
++checksum = "ee48d38b119b0cd71fe4141b30f5ba9c7c5d9f4e7a3a8b4a674e4b6ef789976f"
+ dependencies = [
+  "getrandom 0.3.4",
+  "js-sys",
+@@ -11435,18 +11028,18 @@ checksum = "ccf3ec651a847eb01de73ccad15eb7d99f80485de043efb2f370cd654f4ea44b"
  
  [[package]]
- name = "untrusted"
-@@ -11255,9 +11168,9 @@ dependencies = [
+ name = "wasip2"
+-version = "1.0.1+wasi-0.2.4"
++version = "1.0.2+wasi-0.2.9"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "0562428422c63773dad2c345a1882263bbf4d65cf3f42e90921f787ef5ad58e7"
++checksum = "9517f9239f02c069db75e65f174b3da828fe5f5b945c4dd26bd25d89c03ebcf5"
+ dependencies = [
+  "wit-bindgen",
+ ]
  
  [[package]]
  name = "wasm-bindgen"
 -version = "0.2.105"
-+version = "0.2.106"
++version = "0.2.108"
  source = "registry+https://github.com/rust-lang/crates.io-index"
 -checksum = "da95793dfc411fbbd93f5be7715b0578ec61fe87cb1a42b12eb625caa5c5ea60"
-+checksum = "0d759f433fa64a2d763d1340820e46e111a7a5ab75f993d1852d70b03dbb80fd"
++checksum = "64024a30ec1e37399cf85a7ffefebdb72205ca1c972291c51512360d90bd8566"
  dependencies = [
   "cfg-if",
   "once_cell",
-@@ -11268,9 +11181,9 @@ dependencies = [
+@@ -11457,11 +11050,12 @@ dependencies = [
  
  [[package]]
  name = "wasm-bindgen-futures"
 -version = "0.4.55"
-+version = "0.4.56"
++version = "0.4.58"
  source = "registry+https://github.com/rust-lang/crates.io-index"
 -checksum = "551f88106c6d5e7ccc7cd9a16f312dd3b5d36ea8b4954304657d5dfba115d4a0"
-+checksum = "836d9622d604feee9e5de25ac10e3ea5f2d65b41eac0d9ce72eb5deae707ce7c"
++checksum = "70a6e77fd0ae8029c9ea0063f87c46fde723e7d887703d74ad2616d792e51e6f"
  dependencies = [
   "cfg-if",
++ "futures-util",
   "js-sys",
-@@ -11281,9 +11194,9 @@ dependencies = [
+  "once_cell",
+  "wasm-bindgen",
+@@ -11470,9 +11064,9 @@ dependencies = [
  
  [[package]]
  name = "wasm-bindgen-macro"
 -version = "0.2.105"
-+version = "0.2.106"
++version = "0.2.108"
  source = "registry+https://github.com/rust-lang/crates.io-index"
 -checksum = "04264334509e04a7bf8690f2384ef5265f05143a4bff3889ab7a3269adab59c2"
-+checksum = "48cb0d2638f8baedbc542ed444afc0644a29166f1595371af4fecf8ce1e7eeb3"
++checksum = "008b239d9c740232e71bd39e8ef6429d27097518b6b30bdf9086833bd5b6d608"
  dependencies = [
   "quote",
   "wasm-bindgen-macro-support",
-@@ -11291,9 +11204,9 @@ dependencies = [
+@@ -11480,22 +11074,22 @@ dependencies = [
  
  [[package]]
  name = "wasm-bindgen-macro-support"
 -version = "0.2.105"
-+version = "0.2.106"
++version = "0.2.108"
  source = "registry+https://github.com/rust-lang/crates.io-index"
 -checksum = "420bc339d9f322e562942d52e115d57e950d12d88983a14c79b86859ee6c7ebc"
-+checksum = "cefb59d5cd5f92d9dcf80e4683949f15ca4b511f4ac0a6e14d4e1ac60c6ecd40"
++checksum = "5256bae2d58f54820e6490f9839c49780dff84c65aeab9e772f15d5f0e913a55"
  dependencies = [
   "bumpalo",
   "proc-macro2",
-@@ -11304,9 +11217,9 @@ dependencies = [
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+  "wasm-bindgen-shared",
+ ]
  
  [[package]]
  name = "wasm-bindgen-shared"
 -version = "0.2.105"
-+version = "0.2.106"
++version = "0.2.108"
  source = "registry+https://github.com/rust-lang/crates.io-index"
 -checksum = "76f218a38c84bcb33c25ec7059b07847d465ce0e0a76b995e134a45adcb6af76"
-+checksum = "cbc538057e648b67f72a982e708d485b2efa771e1ac05fec311f9f63e5800db4"
++checksum = "1f01b580c9ac74c8d8f0c0e4afb04eeef2acf145458e52c03845ee9cd23e3d12"
  dependencies = [
   "unicode-ident",
  ]
-@@ -11332,7 +11245,7 @@ checksum = "673a33c33048a5ade91a6b139580fa174e19fb0d23f396dca9fa15f2e1e49b35"
+@@ -11515,35 +11109,34 @@ dependencies = [
+ 
+ [[package]]
+ name = "wayland-backend"
+-version = "0.3.11"
++version = "0.3.12"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "673a33c33048a5ade91a6b139580fa174e19fb0d23f396dca9fa15f2e1e49b35"
++checksum = "fee64194ccd96bf648f42a65a7e589547096dfa702f7cadef84347b66ad164f9"
  dependencies = [
   "cc",
-  "downcast-rs 1.2.1",
-- "rustix 1.1.2",
+  "downcast-rs",
+- "rustix 1.1.3",
+- "scoped-tls",
 + "rustix",
-  "scoped-tls",
   "smallvec",
   "wayland-sys",
-@@ -11345,7 +11258,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "c66a47e840dc20793f2264eb4b3e4ecb4b75d91c0dd4af04b456128e0bdd449d"
+ ]
+ 
+ [[package]]
+ name = "wayland-client"
+-version = "0.31.11"
++version = "0.31.12"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "c66a47e840dc20793f2264eb4b3e4ecb4b75d91c0dd4af04b456128e0bdd449d"
++checksum = "b8e6faa537fbb6c186cb9f1d41f2f811a4120d1b57ec61f50da451a0c5122bec"
  dependencies = [
   "bitflags 2.10.0",
-- "rustix 1.1.2",
+- "rustix 1.1.3",
 + "rustix",
   "wayland-backend",
   "wayland-scanner",
  ]
-@@ -11399,9 +11312,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "wayland-protocols"
+-version = "0.32.9"
++version = "0.32.10"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "efa790ed75fbfd71283bd2521a1cfdc022aabcc28bdcff00851f9e4ae88d9901"
++checksum = "baeda9ffbcfc8cd6ddaade385eaf2393bd2115a69523c735f12242353c3df4f3"
+ dependencies = [
+  "bitflags 2.10.0",
+  "wayland-backend",
+@@ -11553,9 +11146,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "wayland-protocols-wlr"
+-version = "0.3.9"
++version = "0.3.10"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "efd94963ed43cf9938a090ca4f7da58eb55325ec8200c3848963e98dc25b78ec"
++checksum = "e9597cdf02cf0c34cd5823786dce6b5ae8598f05c2daf5621b6e178d4f7345f3"
+ dependencies = [
+  "bitflags 2.10.0",
+  "wayland-backend",
+@@ -11566,31 +11159,29 @@ dependencies = [
+ 
+ [[package]]
+ name = "wayland-scanner"
+-version = "0.31.7"
++version = "0.31.8"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "54cb1e9dc49da91950bdfd8b848c49330536d9d1fb03d4bfec8cae50caa50ae3"
++checksum = "5423e94b6a63e68e439803a3e153a9252d5ead12fd853334e2ad33997e3889e3"
+ dependencies = [
+  "proc-macro2",
+- "quick-xml 0.37.5",
++ "quick-xml 0.38.4",
+  "quote",
+ ]
+ 
+ [[package]]
+ name = "wayland-sys"
+-version = "0.31.7"
++version = "0.31.8"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "34949b42822155826b41db8e5d0c1be3a2bd296c747577a43a3e6daefc296142"
++checksum = "1e6dbfc3ac5ef974c92a2235805cc0114033018ae1290a72e474aa8b28cbbdfd"
+ dependencies = [
+- "dlib",
+- "log",
+  "pkg-config",
+ ]
  
  [[package]]
  name = "web-sys"
 -version = "0.3.82"
-+version = "0.3.83"
++version = "0.3.85"
  source = "registry+https://github.com/rust-lang/crates.io-index"
 -checksum = "3a1f95c0d03a47f4ae1f7a64643a6bb97465d9b740f0fa8f90ea33915c99a9a1"
-+checksum = "9b32828d774c412041098d182a8b38b16ea816958e07cf40eec2bc080ae137ac"
++checksum = "312e32e551d92129218ea9a2452120f4aabc03529ef03e4d0d82fb2780608598"
  dependencies = [
   "js-sys",
   "wasm-bindgen",
-@@ -11555,10 +11468,10 @@ version = "0.6.0"
+@@ -11608,9 +11199,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "webkit2gtk"
+-version = "2.0.1"
++version = "2.0.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "76b1bc1e54c581da1e9f179d0b38512ba358fb1af2d634a1affe42e37172361a"
++checksum = "a1027150013530fb2eaf806408df88461ae4815a45c541c8975e61d6f2fc4793"
+ dependencies = [
+  "bitflags 1.3.2",
+  "cairo-rs",
+@@ -11632,9 +11223,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "webkit2gtk-sys"
+-version = "2.0.1"
++version = "2.0.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "62daa38afc514d1f8f12b8693d30d5993ff77ced33ce30cd04deebc267a6d57c"
++checksum = "916a5f65c2ef0dfe12fff695960a2ec3d4565359fdbb2e9943c974e06c734ea5"
+ dependencies = [
+  "bitflags 1.3.2",
+  "cairo-sys-rs",
+@@ -11667,18 +11258,18 @@ checksum = "5f20c57d8d7db6d3b86154206ae5d8fba62dd39573114de97c2cb0578251f8e1"
+ 
+ [[package]]
+ name = "webpki-roots"
+-version = "1.0.4"
++version = "1.0.5"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "b2878ef029c47c6e8cf779119f20fcf52bde7ad42a731b2a304bc221df17571e"
++checksum = "12bed680863276c63889429bfd6cab3b99943659923822de1c8a39c49e4d722c"
+ dependencies = [
+  "rustls-pki-types",
+ ]
+ 
+ [[package]]
+ name = "webview2-com"
+-version = "0.38.0"
++version = "0.38.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "d4ba622a989277ef3886dd5afb3e280e3dd6d974b766118950a08f8f678ad6a4"
++checksum = "7130243a7a5b33c54a444e54842e6a9e133de08b5ad7b5861cd8ed9a6a5bc96a"
+ dependencies = [
+  "webview2-com-macros",
+  "webview2-com-sys",
+@@ -11690,22 +11281,22 @@ dependencies = [
+ 
+ [[package]]
+ name = "webview2-com-macros"
+-version = "0.8.0"
++version = "0.8.1"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "1d228f15bba3b9d56dde8bddbee66fa24545bd17b48d5128ccf4a8742b18e431"
++checksum = "67a921c1b6914c367b2b823cd4cde6f96beec77d30a939c8199bb377cf9b9b54"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+ name = "webview2-com-sys"
+-version = "0.38.0"
++version = "0.38.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "36695906a1b53a3bf5c4289621efedac12b73eeb0b89e7e1a89b517302d5d75c"
++checksum = "381336cfffd772377d291702245447a5251a2ffa5bad679c99e61bc48bacbf9c"
+ dependencies = [
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "windows 0.61.3",
+  "windows-core 0.61.2",
+ ]
+@@ -11753,10 +11344,10 @@ version = "0.6.0"
  source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "d9bec5a31f3f9362f2258fd0e9c9dd61a9ca432e7306cc78c444258f0dce9a9c"
  dependencies = [
@@ -3138,25 +5396,33 @@ index 6ee5075ea..291e43241 100644
   "raw-window-handle",
   "windows-sys 0.59.0",
   "windows-version",
-@@ -11720,6 +11633,17 @@ dependencies = [
-  "windows-strings 0.4.2",
+@@ -11861,7 +11452,7 @@ checksum = "053e2e040ab57b9dc951b72c264860db7eb3b0200ba345b4e4c3b14f67855ddf"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
  ]
  
-+[[package]]
-+name = "windows-registry"
-+version = "0.6.1"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "02752bf7fbdcce7f2a27a742f798510f3e5ad88dbe84871e5168e2120c3d5720"
-+dependencies = [
-+ "windows-link 0.2.1",
-+ "windows-result 0.4.1",
-+ "windows-strings 0.5.1",
-+]
-+
  [[package]]
- name = "windows-result"
- version = "0.3.4"
-@@ -12126,15 +12050,14 @@ checksum = "f17a85883d4e6d00e8a97c586de764dabcc06133f7f1d55dce5cdc070ad7fe59"
+@@ -11872,7 +11463,7 @@ checksum = "3f316c4a2570ba26bbec722032c4099d8c8bc095efccdc15688708623367e358"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -12329,22 +11920,21 @@ dependencies = [
+ 
+ [[package]]
+ name = "wit-bindgen"
+-version = "0.46.0"
++version = "0.51.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "f17a85883d4e6d00e8a97c586de764dabcc06133f7f1d55dce5cdc070ad7fe59"
++checksum = "d7249219f66ced02969388cf2bb044a09756a083d0fab1e566056b04d9fbcaa5"
  
  [[package]]
  name = "wl-clipboard-rs"
@@ -3171,12 +5437,21 @@ index 6ee5075ea..291e43241 100644
   "os_pipe",
 - "rustix 0.38.44",
 - "tempfile",
+- "thiserror 2.0.17",
 + "rustix",
-  "thiserror 2.0.17",
++ "thiserror 2.0.18",
   "tree_magic_mini",
   "wayland-backend",
-@@ -12156,7 +12079,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "728b7d4c8ec8d81cab295e0b5b8a4c263c0d41a785fb8f8c4df284e5411140a2"
+  "wayland-client",
+@@ -12360,12 +11950,12 @@ checksum = "9edde0db4769d2dc68579893f2306b26c6ecfbe0ef499b013d731b7b9247e0b9"
+ 
+ [[package]]
+ name = "wry"
+-version = "0.53.5"
++version = "0.54.1"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "728b7d4c8ec8d81cab295e0b5b8a4c263c0d41a785fb8f8c4df284e5411140a2"
++checksum = "5ed1a195b0375491dd15a7066a10251be217ce743cf4bbbbdcf5391d6473bee0"
  dependencies = [
   "base64 0.22.1",
 - "block2 0.6.2",
@@ -3184,7 +5459,7 @@ index 6ee5075ea..291e43241 100644
   "cookie",
   "crossbeam-channel",
   "dirs 6.0.0",
-@@ -12171,10 +12094,10 @@ dependencies = [
+@@ -12380,10 +11970,10 @@ dependencies = [
   "kuchikiki",
   "libc",
   "ndk",
@@ -3197,54 +5472,305 @@ index 6ee5075ea..291e43241 100644
   "objc2-ui-kit",
   "objc2-web-kit",
   "once_cell",
-@@ -12231,7 +12154,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -12392,7 +11982,7 @@ dependencies = [
+  "sha2",
+  "soup3",
+  "tao-macros",
+- "thiserror 2.0.17",
++ "thiserror 2.0.18",
+  "url",
+  "webkit2gtk",
+  "webkit2gtk-sys",
+@@ -12440,7 +12030,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "9993aa5be5a26815fe2c3eacfc1fde061fc1a1f094bf1ad2a18bf9c495dd7414"
  dependencies = [
   "gethostname",
-- "rustix 1.1.2",
+- "rustix 1.1.3",
 + "rustix",
   "x11rb-protocol",
  ]
  
-@@ -12248,7 +12171,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
+@@ -12457,7 +12047,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
  checksum = "32e45ad4206f6d2479085147f02bc2ef834ac85886624a23575ae137c8aa8156"
  dependencies = [
   "libc",
-- "rustix 1.1.2",
+- "rustix 1.1.3",
++ "rustix",
+ ]
+ 
+ [[package]]
+@@ -12495,7 +12085,7 @@ checksum = "b659052874eb698efe5b9e8cf382204678a0086ebf46982b79d6ca3182927e5d"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+  "synstructure",
+ ]
+ 
+@@ -12533,9 +12123,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "zbus"
+-version = "5.12.0"
++version = "5.13.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "b622b18155f7a93d1cd2dc8c01d2d6a44e08fb9ebb7b3f9e6ed101488bad6c91"
++checksum = "1bfeff997a0aaa3eb20c4652baf788d2dfa6d2839a0ead0b3ff69ce2f9c4bdd1"
+ dependencies = [
+  "async-broadcast",
+  "async-executor",
+@@ -12551,19 +12141,19 @@ dependencies = [
+  "futures-core",
+  "futures-lite",
+  "hex",
+- "nix 0.30.1",
++ "libc",
+  "ordered-stream",
 + "rustix",
+  "serde",
+  "serde_repr",
+- "tokio",
+  "tracing",
+  "uds_windows",
+  "uuid",
+  "windows-sys 0.61.2",
+  "winnow 0.7.14",
+- "zbus_macros 5.12.0",
+- "zbus_names 4.2.0",
+- "zvariant 5.8.0",
++ "zbus_macros 5.13.2",
++ "zbus_names 4.3.1",
++ "zvariant 5.9.2",
+ ]
+ 
+ [[package]]
+@@ -12575,23 +12165,23 @@ dependencies = [
+  "proc-macro-crate 3.4.0",
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+  "zvariant_utils 2.1.0",
+ ]
+ 
+ [[package]]
+ name = "zbus_macros"
+-version = "5.12.0"
++version = "5.13.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "1cdb94821ca8a87ca9c298b5d1cbd80e2a8b67115d99f6e4551ac49e42b6a314"
++checksum = "0bbd5a90dbe8feee5b13def448427ae314ccd26a49cac47905cafefb9ff846f1"
+ dependencies = [
+  "proc-macro-crate 3.4.0",
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
+- "zbus_names 4.2.0",
+- "zvariant 5.8.0",
+- "zvariant_utils 3.2.1",
++ "syn 2.0.114",
++ "zbus_names 4.3.1",
++ "zvariant 5.9.2",
++ "zvariant_utils 3.3.0",
+ ]
+ 
+ [[package]]
+@@ -12607,34 +12197,33 @@ dependencies = [
+ 
+ [[package]]
+ name = "zbus_names"
+-version = "4.2.0"
++version = "4.3.1"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "7be68e64bf6ce8db94f63e72f0c7eb9a60d733f7e0499e628dfab0f84d6bcb97"
++checksum = "ffd8af6d5b78619bab301ff3c560a5bd22426150253db278f164d6cf3b72c50f"
+ dependencies = [
+  "serde",
+- "static_assertions",
+  "winnow 0.7.14",
+- "zvariant 5.8.0",
++ "zvariant 5.9.2",
+ ]
+ 
+ [[package]]
+ name = "zerocopy"
+-version = "0.8.31"
++version = "0.8.37"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "fd74ec98b9250adb3ca554bdde269adf631549f51d8a8f8f0a10b50f1cb298c3"
++checksum = "7456cf00f0685ad319c5b1693f291a650eaf345e941d082fc4e03df8a03996ac"
+ dependencies = [
+  "zerocopy-derive",
+ ]
+ 
+ [[package]]
+ name = "zerocopy-derive"
+-version = "0.8.31"
++version = "0.8.37"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "d8a8d209fdf45cf5138cbb5a506f6b52522a25afccc534d1475dad8e31105c6a"
++checksum = "1328722bbf2115db7e19d69ebcc15e795719e2d66b60827c6a69a117365e37a0"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
  ]
  
  [[package]]
-@@ -12517,9 +12440,9 @@ dependencies = [
+@@ -12654,7 +12243,7 @@ checksum = "d71e5d6e06ab090c67b5e44993ec16b72dcbaabc526db883a360057678b48502"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+  "synstructure",
+ ]
+ 
+@@ -12669,13 +12258,13 @@ dependencies = [
+ 
+ [[package]]
+ name = "zeroize_derive"
+-version = "1.4.2"
++version = "1.4.3"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "ce36e65b0d2999d2aafac989fb249189a141aee1f53c612c1f37d72631959f69"
++checksum = "85a5b4158499876c763cb03bc4e49185d3cccbabb15b33c627f7884f43db852e"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -12708,7 +12297,7 @@ checksum = "eadce39539ca5cb3985590102671f2567e659fca9666581ad3411d59207951f3"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+@@ -12720,21 +12309,21 @@ dependencies = [
+  "arbitrary",
+  "bzip2",
+  "crc32fast",
+- "indexmap 2.12.1",
++ "indexmap 2.13.0",
+  "memchr",
+ ]
  
  [[package]]
  name = "zlib-rs"
--version = "0.5.2"
-+version = "0.5.4"
+-version = "0.6.0"
++version = "0.5.5"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "a7948af682ccbc3342b6e9420e8c51c1fe5d7bf7756002b4a3c6cabfe96a7e3c"
++checksum = "40990edd51aae2c2b6907af74ffb635029d5788228222c4bb811e9351c0caad3"
+ 
+ [[package]]
+ name = "zmij"
+-version = "1.0.6"
++version = "1.0.19"
  source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "2f06ae92f42f5e5c42443fd094f245eb656abf56dd7cce9b8b263236565e00f2"
-+checksum = "51f936044d677be1a1168fae1d03b583a285a5dd9d8cbf7b24c23aa1fc775235"
+-checksum = "aac060176f7020d62c3bcc1cdbcec619d54f48b07ad1963a3f80ce7a0c17755f"
++checksum = "3ff05f8caa9038894637571ae6b9e29466c1f4f829d26c9b28f869a29cbe3445"
  
  [[package]]
  name = "zune-core"
+@@ -12766,17 +12355,17 @@ dependencies = [
+ 
+ [[package]]
+ name = "zvariant"
+-version = "5.8.0"
++version = "5.9.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "2be61892e4f2b1772727be11630a62664a1826b62efa43a6fe7449521cb8744c"
++checksum = "68b64ef4f40c7951337ddc7023dd03528a57a3ce3408ee9da5e948bd29b232c4"
+ dependencies = [
+  "endi",
+  "enumflags2",
+  "serde",
+  "url",
+  "winnow 0.7.14",
+- "zvariant_derive 5.8.0",
+- "zvariant_utils 3.2.1",
++ "zvariant_derive 5.9.2",
++ "zvariant_utils 3.3.0",
+ ]
+ 
+ [[package]]
+@@ -12788,21 +12377,21 @@ dependencies = [
+  "proc-macro-crate 3.4.0",
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+  "zvariant_utils 2.1.0",
+ ]
+ 
+ [[package]]
+ name = "zvariant_derive"
+-version = "5.8.0"
++version = "5.9.2"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "da58575a1b2b20766513b1ec59d8e2e68db2745379f961f86650655e862d2006"
++checksum = "484d5d975eb7afb52cc6b929c13d3719a20ad650fea4120e6310de3fc55e415c"
+ dependencies = [
+  "proc-macro-crate 3.4.0",
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
+- "zvariant_utils 3.2.1",
++ "syn 2.0.114",
++ "zvariant_utils 3.3.0",
+ ]
+ 
+ [[package]]
+@@ -12813,18 +12402,18 @@ checksum = "c51bcff7cc3dbb5055396bcf774748c3dab426b4b8659046963523cee4808340"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+- "syn 2.0.112",
++ "syn 2.0.114",
+ ]
+ 
+ [[package]]
+ name = "zvariant_utils"
+-version = "3.2.1"
++version = "3.3.0"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "c6949d142f89f6916deca2232cf26a8afacf2b9fdc35ce766105e104478be599"
++checksum = "f75c23a64ef8f40f13a6989991e643554d9bef1d682a281160cf0c1bc389c5e9"
+ dependencies = [
+  "proc-macro2",
+  "quote",
+  "serde",
+- "syn 2.0.112",
++ "syn 2.0.114",
+  "winnow 0.7.14",
+ ]
 diff --git a/Cargo.toml b/Cargo.toml
-index aa9aea478..11e2a4194 100644
+index 66d3fa1b0..c2eef79a2 100644
 --- a/Cargo.toml
 +++ b/Cargo.toml
-@@ -65,7 +65,7 @@ gitbutler-workspace = { path = "crates/gitbutler-workspace" }
- 
+@@ -191,7 +191,7 @@ rusqlite = { version = "0.38.0", features = ["bundled"] }
+ backoff = "0.4.0"
  bstr = "1.12.1"
  # Add the `tracing` or `tracing-detail` features to see more of gitoxide in the logs. Useful to see which programs it invokes.
--gix = { version = "0.75.0", git = "https://github.com/GitoxideLabs/gitoxide", branch = "main", default-features = false, features = [
-+gix = { version = "0.76.0", default-features = false, features = [
+-gix = { version = "0.78.0", git = "https://github.com/GitoxideLabs/gitoxide", branch = "main", default-features = false, features = [
++gix = { version = "0.78.0", default-features = false, features = [
  ] }
  ts-rs = { version = "11.1.0", features = ["serde-compat", "no-serde-warnings"] }
- gix-testtools = "0.16.1"
+ gix-testtools = "0.18.0"
 diff --git a/crates/gitbutler-git/Cargo.toml b/crates/gitbutler-git/Cargo.toml
-index 6a2272521..265fb1a25 100644
+index ab08487cf..91b2734a6 100644
 --- a/crates/gitbutler-git/Cargo.toml
 +++ b/crates/gitbutler-git/Cargo.toml
-@@ -62,7 +62,7 @@ windows = { version = "0.62.0", features = [
+@@ -59,7 +59,7 @@ windows = { version = "0.62.0", features = [
  ] }
  tokio = { workspace = true, optional = true, features = ["sync", "rt"] }
  # TODO: use released version once published.
diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
index 193bcff0d2c9..5f093ec3b44b 100644
--- a/pkgs/by-name/gi/gitbutler/package.nix
+++ b/pkgs/by-name/gi/gitbutler/package.nix
@@ -26,37 +26,22 @@
   webkitgtk_4_1,
   wrapGAppsHook4,
   dart-sass,
-  fetchpatch,
 }:
 
-let
-  excludeSpec = spec: [
-    "--exclude"
-    spec
-  ];
-in
-
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gitbutler";
-  version = "0.18.3";
+  version = "0.18.8";
 
   src = fetchFromGitHub {
     owner = "gitbutlerapp";
     repo = "gitbutler";
     tag = "release/${finalAttrs.version}";
-    hash = "sha256-N/xs63QjqEgDXAOEZpzBRl1QrwDlcYyFWSyNlku6tKw=";
+    hash = "sha256-OSM2yjiz3I5+SVpcJSWCDyS4y4w9JJ/8CAP2BK0sL7o=";
   };
 
   # Workaround for https://github.com/NixOS/nixpkgs/issues/359340
   cargoPatches = [
     ./gix-from-crates-io.patch
-
-    # This allows building tests with release mode instead of setting checkType = "debug";
-    (fetchpatch {
-      name = "remove-test-askpass-path-workaround.patch";
-      url = "https://github.com/Mrmaxmeier/gitbutler/commit/34bcde7db1fa44b801428535ed4c60881d4fc4e1.patch";
-      hash = "sha256-BjFSkkCdS0HxqeJNA/RmuIVzkfTZZ/kBhMDM+TwCwp4=";
-    })
   ];
 
   # Let Tauri know what version we're building and deactivate the built-in updater
@@ -74,12 +59,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail 'checkUpdate = tauriCheck;' 'checkUpdate = () => null;'
   '';
 
-  cargoHash = "sha256-jJ8fUBv9M9aZYSgymh/FeyLOT4h4cynqi/4fnuAbIDQ=";
+  cargoHash = "sha256-L53iIVxv3KtmXiqITad1enIMX3Iu/mWSJJPZk7KAWuM=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     fetcherVersion = 2;
-    hash = "sha256-R1EYyMy0oVX9G6GYrjIsWx7J9vfkdM4fLlydteVsi7E=";
+    hash = "sha256-IAsEzM9kmZWnh390CV7mOyOshVlESsyoNT0ZvdY03KY=";
   };
 
   nativeBuildInputs = [
@@ -119,7 +104,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoTestFlags = [
     "--workspace"
   ]
-  ++ lib.concatMap excludeSpec [
+  # Exclude these workspace crates from testing
+  ++ lib.concatMap (crate: [ "--exclude=${crate}" ]) [
     # Requires Git directories
     "but-core"
     "but-rebase"
@@ -133,19 +119,29 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "gitbutler-edit-mode"
     "but-cherry-apply"
     "but-worktrees"
-    # tui::get_text::tests::git_editor_takes_precedence
-    "but"
-    # thread 'hooks::pre_push_hook_failure' (38982) panicked at crates/gitbutler-repo/tests/hooks.rs:83:18:
-    # success: Text file busy (os error 26)
-    "gitbutler-repo"
   ]
   ++ [
+    "--"
+  ]
+  # Skip these specific tests
+  ++ lib.concatMap (test: [ "--skip=${test}" ]) [
     # These tests try connecting to a local address (192.0.2.1) and expect the
     # connection to fail in a certain way. When run on macOS with a network
     # sandbox (?) these tests fail while preparing the socket.
     # https://github.com/NixOS/nixpkgs/pull/473706#issuecomment-3734337124
-    "--"
-    "--skip=test_is_network_error"
+    "test_is_network_error"
+    # assertion `left == right` failed: GIT_EDITOR should take precedence if git is executed correctly
+    #  left: "vi"
+    # right: "from-GIT_EDITOR"
+    "git_editor_takes_precedence"
+    # FLAKY (try again): child exited unsuccessfully: ExitStatus(unix_wait_status(10752))
+    "migrations_in_parallel_with_processes"
+    # Archive at 'tests/fixtures/generated-archives/[...].tar' not found [..] Error: No such file or directory (os error 2)
+    "merge_first_branch_into_gb_local_and_verify_rebase"
+    "json_output_with_dangling_commits"
+    "two_dangling_commits_different_branches"
+    # darwin: Error: timeout waiting for matching event
+    "track_directory_changes_after_rename"
   ];
 
   env = {
@@ -157,7 +153,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # `fetchPnpmDeps` and `pnpmConfigHook` use a specific version of pnpm, not upstream's
     COREPACK_ENABLE_STRICT = 0;
 
-    # task tracing requires Tokio to be built with RUSTFLAGS="--cfg tokio_unstable"!
+    # task tracing requires Tokio to be built with RUSTFLAGS="--cfg tokio_unstable"
     RUSTFLAGS = "--cfg tokio_unstable";
 
     TUBRO_BINARY_PATH = lib.getExe turbo;
