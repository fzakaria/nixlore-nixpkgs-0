From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] watchman: 2026.01.19.00 -> 2026.07.27.00
Date: Fri, 31 Jul 2026 20:51:07 +0000
Message-ID: <547897.patch.81b5d5c3361c@nixpkgs.nixlore.dev>
In-Reply-To: <547897@nixpkgs.nixlore.dev>
References: <547897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547897/commits/81b5d5c3361c5268e9e3eb70d7371860e1d3bc8d
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebook/watchman/compare/v2026.01.19.00...v2026.07.27.00
---
 pkgs/by-name/wa/watchman/Cargo.lock           | 465 ++++++-------
 .../watchman/fmt-12.2.0-format-header.patch   | 611 ++++++++++++++++++
 pkgs/by-name/wa/watchman/glog-0.7.patch       |  21 -
 pkgs/by-name/wa/watchman/package.nix          |  15 +-
 4 files changed, 865 insertions(+), 247 deletions(-)
 create mode 100644 pkgs/by-name/wa/watchman/fmt-12.2.0-format-header.patch
 delete mode 100644 pkgs/by-name/wa/watchman/glog-0.7.patch

diff --git a/pkgs/by-name/wa/watchman/Cargo.lock b/pkgs/by-name/wa/watchman/Cargo.lock
index 4bd8d68bd690..9b8890ee5b10 100644
--- a/pkgs/by-name/wa/watchman/Cargo.lock
+++ b/pkgs/by-name/wa/watchman/Cargo.lock
@@ -16,48 +16,72 @@ dependencies = [
 ]
 
 [[package]]
-name = "ansi_term"
-version = "0.12.1"
+name = "anstream"
+version = "1.0.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "d52a9bb7ec0cf484c551830a7ce27bd20d67eac647e1befb56b0be4ee39a55d2"
+checksum = "824a212faf96e9acacdbd09febd34438f8f711fb84e09a8916013cd7815ca28d"
 dependencies = [
- "winapi",
+ "anstyle",
+ "anstyle-parse",
+ "anstyle-query",
+ "anstyle-wincon",
+ "colorchoice",
+ "is_terminal_polyfill",
+ "utf8parse",
 ]
 
 [[package]]
-name = "anyhow"
-version = "1.0.100"
+name = "anstyle"
+version = "1.0.14"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "a23eb6b1614318a8071c9b2521f36b424b2c83db5eb3a0fead4a6c0809af6e61"
+checksum = "940b3a0ca603d1eade50a4846a2afffd5ef57a9feac2c0e2ec2e14f9ead76000"
 
 [[package]]
-name = "atty"
-version = "0.2.14"
+name = "anstyle-parse"
+version = "1.0.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "d9b39be18770d11421cdb1b9947a45dd3f37e93092cbf377614828a319d5fee8"
+checksum = "52ce7f38b242319f7cabaa6813055467063ecdc9d355bbb4ce0c68908cd8130e"
 dependencies = [
- "hermit-abi",
- "libc",
- "winapi",
+ "utf8parse",
 ]
 
 [[package]]
-name = "autocfg"
-version = "1.5.0"
+name = "anstyle-query"
+version = "1.1.5"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "c08606f8c3cbf4ce6ec8e28fb0014a2c086708fe954eaa885384a6165172e7e8"
+checksum = "40c48f72fd53cd289104fc64099abca73db4166ad86ea0b4341abe65af83dadc"
+dependencies = [
+ "windows-sys 0.61.2",
+]
 
 [[package]]
-name = "bitflags"
-version = "1.3.2"
+name = "anstyle-wincon"
+version = "3.0.11"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "bef38d45163c2f1dde094a7dfd33ccf595c92905c8f8f4fdc18d06fb1037718a"
+checksum = "291e6a250ff86cd4a820112fb8898808a366d8f9f58ce16d1f538353ad55747d"
+dependencies = [
+ "anstyle",
+ "once_cell_polyfill",
+ "windows-sys 0.61.2",
+]
+
+[[package]]
+name = "anyhow"
+version = "1.0.104"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "330a5ed07fa54e4702c9d6c4174f74427fc0ef6e214bbd677ae50a5099946470"
+
+[[package]]
+name = "autocfg"
+version = "1.5.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "f2032f911046de80f0a198e0901378627c33f59ea0ac00e363d481118bd70a53"
 
 [[package]]
 name = "bitflags"
-version = "2.10.0"
+version = "2.13.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "812e12b5285cc515a9c72a5c1d3b6d46a19dac5acfef5265968c166106e31dd3"
+checksum = "b588b76d00fde79687d7646a9b5bdf3cc0f655e0bbd080335a95d7e96f3587da"
 
 [[package]]
 name = "byteorder"
@@ -67,9 +91,9 @@ checksum = "1fd0f2584146f6f2ef48085050886acf353beff7305ebd1ae69500e27c67f64b"
 
 [[package]]
 name = "bytes"
-version = "1.11.0"
+version = "1.12.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "b35204fbdc0b3f4446b89fc1ac2cf84a8a68971995d0bf2e925ec7cd960f9cb3"
+checksum = "fc652a48c352aef3ea3aed32080501cf3ef6ed5da78602a020c991775b0aff04"
 dependencies = [
  "serde",
 ]
@@ -82,25 +106,59 @@ checksum = "9330f8b2ff13f34540b44e946ef35111825727b38d33286ef986142615121801"
 
 [[package]]
 name = "cfg_aliases"
-version = "0.2.1"
+version = "0.2.2"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "613afe47fcd5fac7ccf1db93babcb082c5994d996f20b8b159f2ad1658eb5724"
+checksum = "f079e83a288787bcd14a6aea84cee5c87a67c5a3e660c30f557a3d24761b3527"
 
 [[package]]
 name = "clap"
-version = "2.34.0"
+version = "4.6.4"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "a0610544180c38b88101fecf2dd634b174a62eef6946f84dfc6a7127512b381c"
+checksum = "d91e0c145792ef73a6ad36d27c75ac09f1832222a3c209689d90f534685ee5b7"
 dependencies = [
- "ansi_term",
- "atty",
- "bitflags 1.3.2",
+ "clap_builder",
+ "clap_derive",
+]
+
+[[package]]
+name = "clap_builder"
+version = "4.6.2"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "f09628afdcc538b57f3c6341e9c8e9970f18e4a481690a64974d7023bd33548b"
+dependencies = [
+ "anstream",
+ "anstyle",
+ "clap_lex",
  "strsim",
- "textwrap",
- "unicode-width",
- "vec_map",
+ "terminal_size",
+ "unicase",
+ "unicode-width 0.2.2",
 ]
 
+[[package]]
+name = "clap_derive"
+version = "4.6.4"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "d012d2b9d65aca7f18f4d9878a045bc17899bba951561ba5ec3c2ba1eed9a061"
+dependencies = [
+ "heck",
+ "proc-macro2",
+ "quote",
+ "syn 3.0.3",
+]
+
+[[package]]
+name = "clap_lex"
+version = "1.1.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "c8d4a3bb8b1e0c1050499d1815f5ab16d04f0959b233085fb31653fbfc9d98f9"
+
+[[package]]
+name = "colorchoice"
+version = "1.0.5"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "1d07550c9036bf2ae0c684c4297d503f838287c83c53686d05370d0e139ae570"
+
 [[package]]
 name = "crossbeam"
 version = "0.8.4"
@@ -116,18 +174,18 @@ dependencies = [
 
 [[package]]
 name = "crossbeam-channel"
-version = "0.5.15"
+version = "0.5.16"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "82b8f8f868b36967f9606790d1903570de9ceaf870a7bf9fbbd3016d636a2cb2"
+checksum = "d85363c37faeca707aef026efa9f3b34d077bce547e48f770770625c6013679e"
 dependencies = [
  "crossbeam-utils",
 ]
 
 [[package]]
 name = "crossbeam-deque"
-version = "0.8.6"
+version = "0.8.7"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "9dd111b7b7f7d55b72c0a6ae361660ee5853c9af73f70c3c2ef6858b950e2e51"
+checksum = "5181e0de7b61eb03a81e347d6dd8797bae9da5146707b51077e2d71a54ec0ceb"
 dependencies = [
  "crossbeam-epoch",
  "crossbeam-utils",
@@ -135,27 +193,27 @@ dependencies = [
 
 [[package]]
 name = "crossbeam-epoch"
-version = "0.9.18"
+version = "0.9.20"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "5b82ac4a3c2ca9c3460964f020e1402edd5753411d7737aa39c3714ad1b5420e"
+checksum = "2d6914041f254d6e9176c01941b21115dcfb7089e55135a35411081bd106ef3f"
 dependencies = [
  "crossbeam-utils",
 ]
 
 [[package]]
 name = "crossbeam-queue"
-version = "0.3.12"
+version = "0.3.13"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "0f58bbc28f91df819d0aa2a2c00cd19754769c2fad90579b3592b1c9ba7a3115"
+checksum = "803d13fb3b09d88be9f4dbc29062c66b19bf7170867ceb746d2a8689bf6c7a26"
 dependencies = [
  "crossbeam-utils",
 ]
 
 [[package]]
 name = "crossbeam-utils"
-version = "0.8.21"
+version = "0.8.22"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "d0a5c400df2834b80a4c3327b3aad3a4c4cd4de0629063962b03235697506a28"
+checksum = "61803da095bee82a81bb1a452ecc25d3b2f1416d1897eb86430c6159ef717c17"
 
 [[package]]
 name = "duct"
@@ -171,9 +229,9 @@ dependencies = [
 
 [[package]]
 name = "either"
-version = "1.15.0"
+version = "1.17.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "48c757948c5ede0e46177b7add2e67155f70e33c07fea8284df6576da70b3719"
+checksum = "9e5e8f6c15a24b9a3ee5efec809ccd006d3b30e8b3bb63c39af737c7f87daa1d"
 
 [[package]]
 name = "errno"
@@ -193,9 +251,9 @@ checksum = "3a471a38ef8ed83cd6e40aa59c1ffe17db6855c18e3604d9c4ed8c08ebc28678"
 
 [[package]]
 name = "futures"
-version = "0.3.31"
+version = "0.3.33"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "65bc07b1a8bc7c85c5f2e110c476c7389b4554ba72af57d8445ea63a576b0876"
+checksum = "a88cf1f829d945f548cf8fec32c61b1f202b6d93b45848602fc02af4b12ad218"
 dependencies = [
  "futures-channel",
  "futures-core",
@@ -208,9 +266,9 @@ dependencies = [
 
 [[package]]
 name = "futures-channel"
-version = "0.3.31"
+version = "0.3.33"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "2dff15bf788c671c1934e366d07e30c1814a8ef514e1af724a602e8a2fbe1b10"
+checksum = "262590f4fe6afeb0bc83be1daa64e52657fe185690a958af7f3ad0e92085c5ae"
 dependencies = [
  "futures-core",
  "futures-sink",
@@ -218,15 +276,15 @@ dependencies = [
 
 [[package]]
 name = "futures-core"
-version = "0.3.31"
+version = "0.3.33"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "05f29059c0c2090612e8d742178b0580d2dc940c837851ad723096f87af6663e"
+checksum = "2cd50c473c80f6d7c3670a752354b8e569b1a7cbfdc0419ec88e5edad85e0dc7"
 
 [[package]]
 name = "futures-executor"
-version = "0.3.31"
+version = "0.3.33"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "1e28d1d997f585e54aebc3f97d39e72338912123a67330d723fdbb564d646c9f"
+checksum = "6754879cc9f2c66f88c6e5c35344bb0bdb0708b0352b1201815667c7eabc7458"
 dependencies = [
  "futures-core",
  "futures-task",
@@ -235,38 +293,38 @@ dependencies = [
 
 [[package]]
 name = "futures-io"
-version = "0.3.31"
+version = "0.3.33"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "9e5c1b78ca4aae1ac06c48a526a655760685149f0d465d21f37abfe57ce075c6"
+checksum = "4577ecaa3c4f96589d473f679a71b596316f6641bc350038b962a5daf0085d7a"
 
 [[package]]
 name = "futures-macro"
-version = "0.3.31"
+version = "0.3.33"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "162ee34ebcb7c64a8abebc059ce0fee27c2262618d7b60ed8faf72fef13c3650"
+checksum = "2d6d3cde68c518367be28956066ddfef33813991b77a55005a69dae04bf3b10b"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn 2.0.114",
+ "syn 2.0.119",
 ]
 
 [[package]]
 name = "futures-sink"
-version = "0.3.31"
+version = "0.3.33"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "e575fab7d1e0dcb8d0c7bcf9a63ee213816ab51902e6d244a95819acacf1d4f7"
+checksum = "e34418ac499d6305c2fb5ad0ed2f6ac998c5f8ca209b4510f7f94242c647e307"
 
 [[package]]
 name = "futures-task"
-version = "0.3.31"
+version = "0.3.33"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "f90f7dce0722e95104fcb095585910c0977252f286e354b5e3bd38902cd99988"
+checksum = "b231ed28831efb4a61a08580c4bc233ec56bc009f4cd8f52da2c3cb97df0c109"
 
 [[package]]
 name = "futures-util"
-version = "0.3.31"
+version = "0.3.33"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "9fa08315bb612088cc391249efdc3bc77536f16c91f6cf495e6fbe85b20a4a81"
+checksum = "a77a90a256fce34da66415271e30f94ee91c57b04b8a2c042d9cf3220179deaa"
 dependencies = [
  "futures 0.1.31",
  "futures-channel",
@@ -275,9 +333,9 @@ dependencies = [
  "futures-macro",
  "futures-sink",
  "futures-task",
+ "libc",
  "memchr",
  "pin-project-lite",
- "pin-utils",
  "slab",
 ]
 
@@ -301,27 +359,21 @@ checksum = "9229cfe53dfd69f0609a49f65461bd93001ea1ef889cd5529dd176593f5338a1"
 
 [[package]]
 name = "heck"
-version = "0.3.3"
+version = "0.5.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "6d621efb26863f0e9924c6ac577e8275e5e6b77455db64ffa6c65c904e9e132c"
-dependencies = [
- "unicode-segmentation",
-]
+checksum = "2304e00983f87ffb38b55b444b5e3b60a884b5d30c0fca7d82fe33449bbe55ea"
 
 [[package]]
-name = "hermit-abi"
-version = "0.1.19"
+name = "is_terminal_polyfill"
+version = "1.70.2"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "62b467343b94ba476dcb2500d242dadbb39557df889310ac77c5d99100aaac33"
-dependencies = [
- "libc",
-]
+checksum = "a6cb138bb79a146c1bd460005623e142ef0181e3d0219cb493e02f7d08a35695"
 
 [[package]]
 name = "itoa"
-version = "1.0.17"
+version = "1.0.18"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "92ecc6618181def0457392ccd0ee51198e065e016d1d527a7ac1b6dc7c1f09d2"
+checksum = "8f42a60cbdf9a97f5d2305f08a87dc4e09308d1276d28c869c684d7777685682"
 
 [[package]]
 name = "jwalk"
@@ -334,16 +386,16 @@ dependencies = [
 ]
 
 [[package]]
-name = "lazy_static"
-version = "1.5.0"
+name = "libc"
+version = "0.2.189"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "bbd2bcb4c963f2ddae06a2efc7e9f3591312473c50c6685e1f298068316e66fe"
+checksum = "3eaf3ede3fee6db1a4c2ee091bf8a8b4dccdc6d17f656fb07896ee72867612f2"
 
 [[package]]
-name = "libc"
-version = "0.2.180"
+name = "linux-raw-sys"
+version = "0.12.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "bcc35a38544a891a5f7c865aca548a982ccb3b8650a5b06d0fd33a10283c56fc"
+checksum = "32a66949e030da00e8c7d4434b251670a91556f4144941d37452769c25d58a53"
 
 [[package]]
 name = "lock_api"
@@ -362,9 +414,9 @@ checksum = "3e2e65a1a2e43cfcb47a895c4c8b10d1f4a61097f9f254f183aee60cad9c651d"
 
 [[package]]
 name = "memchr"
-version = "2.7.6"
+version = "2.8.3"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "f52b00d39961fc5b2736ea853c9cc86238e165017a493d1d5c8eac6bdc4cc273"
+checksum = "cf8baf1c55e62ffcace7a9f06f4bd9cd3f0c4beb022d3b367256b91b87513d98"
 
 [[package]]
 name = "memoffset"
@@ -377,9 +429,9 @@ dependencies = [
 
 [[package]]
 name = "mio"
-version = "1.1.1"
+version = "1.2.2"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "a69bcab0ad47271a0234d9422b131806bf3968021e5dc9328caf2d4cd58557fc"
+checksum = "30d65c71f1ce40ab09135ce117d742b9f8a19ff91a41a8b57ed50bc2de59c427"
 dependencies = [
  "libc",
  "wasi",
@@ -392,7 +444,7 @@ version = "0.30.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "74523f3a35e05aba87a1d978330aef40f67b0304ac79c1c00b294c9830543db6"
 dependencies = [
- "bitflags 2.10.0",
+ "bitflags",
  "cfg-if",
  "cfg_aliases",
  "libc",
@@ -401,9 +453,9 @@ dependencies = [
 
 [[package]]
 name = "ntapi"
-version = "0.4.2"
+version = "0.4.3"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "c70f219e21142367c70c0b30c6a9e3a14d55b4d12a204d897fbec83a0363f081"
+checksum = "c3b335231dfd352ffb0f8017f3b6027a4917f7df785ea2143d8af2adc66980ae"
 dependencies = [
  "winapi",
 ]
@@ -414,7 +466,7 @@ version = "0.3.2"
 source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "2a180dd8642fa45cdb7dd721cd4c11b1cadd4929ce112ebd8b9f5803cc79d536"
 dependencies = [
- "bitflags 2.10.0",
+ "bitflags",
 ]
 
 [[package]]
@@ -429,9 +481,15 @@ dependencies = [
 
 [[package]]
 name = "once_cell"
-version = "1.21.3"
+version = "1.21.4"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "9f7c3e4beb33f85d45ae3e3a1792185706c8e16d043238c593331cc7cd313b50"
+
+[[package]]
+name = "once_cell_polyfill"
+version = "1.70.2"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "42f5e15c9953c5e4ccceeb2e7382a716482c34515315f7b03532b8b4e8393d2d"
+checksum = "384b8ab6d37215f3c5301a95a4accb5d64aa607f1fcb26a11b5303878451b4fe"
 
 [[package]]
 name = "os_pipe"
@@ -468,54 +526,24 @@ dependencies = [
 
 [[package]]
 name = "pin-project-lite"
-version = "0.2.16"
+version = "0.2.17"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "3b3cff922bd51709b605d9ead9aa71031d81447142d828eb4a6eba76fe619f9b"
-
-[[package]]
-name = "pin-utils"
-version = "0.1.0"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "8b870d8c151b6f2fb93e84a13146138f05d02ed11c7e7c54f8826aaaf7c9f184"
-
-[[package]]
-name = "proc-macro-error"
-version = "1.0.4"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "da25490ff9892aab3fcf7c36f08cfb902dd3e71ca0f9f9517bea02a73a5ce38c"
-dependencies = [
- "proc-macro-error-attr",
- "proc-macro2",
- "quote",
- "syn 1.0.109",
- "version_check",
-]
-
-[[package]]
-name = "proc-macro-error-attr"
-version = "1.0.4"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "a1be40180e52ecc98ad80b184934baf3d0d29f979574e439af5a55274b35f869"
-dependencies = [
- "proc-macro2",
- "quote",
- "version_check",
-]
+checksum = "a89322df9ebe1c1578d689c92318e070967d1042b512afbe49518723f4e6d5cd"
 
 [[package]]
 name = "proc-macro2"
-version = "1.0.105"
+version = "1.0.107"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "535d180e0ecab6268a3e718bb9fd44db66bbbc256257165fc699dadf70d16fe7"
+checksum = "985e7ec9bb745e6ce6535b544d84d6cd6f7ad8bd711c398938ae983b91a766d9"
 dependencies = [
  "unicode-ident",
 ]
 
 [[package]]
 name = "quote"
-version = "1.0.43"
+version = "1.0.47"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "dc74d9a594b72ae6656596548f56f667211f8a97b3d4c3d467150794690dc40a"
+checksum = "1fbf4db142a473a8d80c26bbf18454ed458bf8d26c8219c331daecfdbd079001"
 dependencies = [
  "proc-macro2",
 ]
@@ -528,9 +556,9 @@ checksum = "69cdb34c158ceb288df11e18b4bd39de994f6657d83847bdffdbd7f346754b0f"
 
 [[package]]
 name = "rayon"
-version = "1.11.0"
+version = "1.12.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "368f01d005bf8fd9b1206fb6fa653e6c4a81ceb1466406b81792d87c5677a58f"
+checksum = "fb39b166781f92d482534ef4b4b1b2568f42613b53e5b6c160e24cfbfa30926d"
 dependencies = [
  "either",
  "rayon-core",
@@ -552,7 +580,20 @@ version = "0.5.18"
 source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "ed2bf2547551a7053d6fdfafda3f938979645c44812fbfcda098faae3f1a362d"
 dependencies = [
- "bitflags 2.10.0",
+ "bitflags",
+]
+
+[[package]]
+name = "rustix"
+version = "1.1.4"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "b6fe4565b9518b83ef4f91bb47ce29620ca828bd32cb7e408f0062e9930ba190"
+dependencies = [
+ "bitflags",
+ "errno",
+ "libc",
+ "linux-raw-sys",
+ "windows-sys 0.61.2",
 ]
 
 [[package]]
@@ -563,9 +604,9 @@ checksum = "94143f37725109f92c262ed2cf5e59bce7498c01bcc1502d7b9afe439a4e9f49"
 
 [[package]]
 name = "serde"
-version = "1.0.228"
+version = "1.0.229"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "9a8e94ea7f378bd32cbbd37198a4a91436180c5bb472411e48b5ec2e2124ae9e"
+checksum = "4148590afebada386688f18773da617792bf2ef03ffc1e4cbd2b1d45b023e0ba"
 dependencies = [
  "serde_core",
  "serde_derive",
@@ -595,29 +636,29 @@ dependencies = [
 
 [[package]]
 name = "serde_core"
-version = "1.0.228"
+version = "1.0.229"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "41d385c7d4ca58e59fc732af25c3983b67ac852c1a25000afe1175de458b67ad"
+checksum = "67dca2c9c51e58a4791a4b1ed58308b39c64224d349a935ab5039aa360942a48"
 dependencies = [
  "serde_derive",
 ]
 
 [[package]]
 name = "serde_derive"
-version = "1.0.228"
+version = "1.0.229"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "d540f220d3187173da220f885ab66608367b6574e925011a9353e4badda91d79"
+checksum = "e7a5d71263a5a7d47b41f6b3f06ba276f10cc18b0931f1799f710578e2309348"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn 2.0.114",
+ "syn 3.0.3",
 ]
 
 [[package]]
 name = "serde_json"
-version = "1.0.149"
+version = "1.0.151"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "83fc039473c5595ace860d8c4fafa220ff474b3fc6bfdb4293327f1a37e94d86"
+checksum = "c841b55ecdae098c80dcae9cf767f6f8a0c2cdb3416bbef72181df4d0fe73f14"
 dependencies = [
  "itoa",
  "memchr",
@@ -670,61 +711,37 @@ dependencies = [
 
 [[package]]
 name = "slab"
-version = "0.4.11"
+version = "0.4.12"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "7a2ae44ef20feb57a68b23d846850f861394c2e02dc425a50098ae8c90267589"
+checksum = "0c790de23124f9ab44544d7ac05d60440adc586479ce501c1d6d7da3cd8c9cf5"
 
 [[package]]
 name = "smallvec"
-version = "1.15.1"
+version = "1.15.2"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "67b1b7a3b5fe4f1376887184045fcf45c69e92af734b7aaddc05fb777b6fbd03"
+checksum = "8ed6a63f02c8539c91a8685a86f4099661ba3da017932f6ebbea6de3f0fa7c90"
 
 [[package]]
 name = "socket2"
-version = "0.6.1"
+version = "0.6.5"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "17129e116933cf371d018bb80ae557e889637989d8638274fb25622827b03881"
+checksum = "c3d1e2c7f27f8d4cb10542a02c49005dbd6e93095799d6f3be745fae9f8fedd4"
 dependencies = [
  "libc",
- "windows-sys 0.60.2",
+ "windows-sys 0.61.2",
 ]
 
 [[package]]
 name = "strsim"
-version = "0.8.0"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "8ea5119cdb4c55b55d432abb513a0429384878c15dde60cc77b1c99de1a95a6a"
-
-[[package]]
-name = "structopt"
-version = "0.3.26"
+version = "0.11.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "0c6b5c64445ba8094a6ab0c3cd2ad323e07171012d9c98b0b15651daf1787a10"
-dependencies = [
- "clap",
- "lazy_static",
- "structopt-derive",
-]
-
-[[package]]
-name = "structopt-derive"
-version = "0.4.18"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "dcb5ae327f9cc13b68763b5749770cb9e048a99bd9dfdfa58d0cf05d5f64afe0"
-dependencies = [
- "heck",
- "proc-macro-error",
- "proc-macro2",
- "quote",
- "syn 1.0.109",
-]
+checksum = "7da8b5736845d9f2fcb837ea5d9e2628564b3b043a70948a3f0b778838c5fb4f"
 
 [[package]]
 name = "syn"
-version = "1.0.109"
+version = "2.0.119"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "72b64191b275b66ffe2469e8af2c1cfe3bafa67b529ead792a6d0160888b4237"
+checksum = "872831b642d1a07999a962a351ed35b955ea2cfc8f3862091e2a240a84f17297"
 dependencies = [
  "proc-macro2",
  "quote",
@@ -733,9 +750,9 @@ dependencies = [
 
 [[package]]
 name = "syn"
-version = "2.0.114"
+version = "3.0.3"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "d4d107df263a3013ef9b1879b0df87d706ff80f65a86ea879bd9c31f9b307c2a"
+checksum = "53e9bae58849f64dfa4f5d5ae372c8341f7305f82a3868709269343628b659a3"
 dependencies = [
  "proc-macro2",
  "quote",
@@ -762,43 +779,44 @@ version = "0.2.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "d9a2882c514780a1973df90de9d68adcd8871bacc9a6331c3f28e6d2ff91a3d1"
 dependencies = [
- "unicode-width",
+ "unicode-width 0.1.14",
 ]
 
 [[package]]
-name = "textwrap"
-version = "0.11.0"
+name = "terminal_size"
+version = "0.4.4"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "d326610f408c7a4eb6f51c37c330e496b08506c9457c9d34287ecc38809fb060"
+checksum = "230a1b821ccbd75b185820a1f1ff7b14d21da1e442e22c0863ea5f08771a8874"
 dependencies = [
- "unicode-width",
+ "rustix",
+ "windows-sys 0.61.2",
 ]
 
 [[package]]
 name = "thiserror"
-version = "2.0.18"
+version = "2.0.19"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "4288b5bcbc7920c07a1149a35cf9590a2aa808e0bc1eafaade0b80947865fbc4"
+checksum = "09a43598840e33d5b0331f38c5e30d13bb11c11210a4b58f0d9b18a5a5eefcd9"
 dependencies = [
  "thiserror-impl",
 ]
 
 [[package]]
 name = "thiserror-impl"
-version = "2.0.18"
+version = "2.0.19"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "ebc4ee7f67670e9b64d05fa4253e753e016c6c95ff35b89b7941d6b856dec1d5"
+checksum = "43cbfe0cf76104d42a574802844187e84a305e531ed54455f11fbde0f10541cd"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn 2.0.114",
+ "syn 3.0.3",
 ]
 
 [[package]]
 name = "tokio"
-version = "1.49.0"
+version = "1.53.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "72a2903cd7736441aac9df9d7688bd0ce48edccaadf181c3b90be801e81d3d86"
+checksum = "202caea871b69668250d242070849eb495be178ed697a3e98aebce5bc81a0bed"
 dependencies = [
  "bytes",
  "libc",
@@ -814,20 +832,20 @@ dependencies = [
 
 [[package]]
 name = "tokio-macros"
-version = "2.6.0"
+version = "2.7.2"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "af407857209536a95c8e56f8231ef2c2e2aff839b22e07a1ffcbc617e9db9fa5"
+checksum = "78773a2a397f451582ce068015985c33193cf6dea8b74d2a639fe457b2f07b0e"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn 2.0.114",
+ "syn 3.0.3",
 ]
 
 [[package]]
 name = "tokio-util"
-version = "0.7.18"
+version = "0.7.19"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "9ae9cec805b01e8fc3fd2fe289f89149a9b66dd16786abd8b19cfa7b48cb0098"
+checksum = "494815d09bf52b5548659851081238f0ca39ff638363907596da739561c62c52"
 dependencies = [
  "bytes",
  "futures-core",
@@ -835,6 +853,7 @@ dependencies = [
  "futures-sink",
  "futures-util",
  "hashbrown",
+ "libc",
  "pin-project-lite",
  "slab",
  "tokio",
@@ -860,16 +879,16 @@ dependencies = [
 ]
 
 [[package]]
-name = "unicode-ident"
-version = "1.0.22"
+name = "unicase"
+version = "2.9.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "9312f7c4f6ff9069b165498234ce8be658059c6728633667c526e27dc2cf1df5"
+checksum = "dbc4bc3a9f746d862c45cb89d705aa10f187bb96c76001afab07a0d35ce60142"
 
 [[package]]
-name = "unicode-segmentation"
-version = "1.12.0"
+name = "unicode-ident"
+version = "1.0.24"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "f6ccf251212114b54433ec949fd6a7841275f9ada20dddd2f29e9ceea4501493"
+checksum = "e6e4313cd5fcd3dad5cafa179702e2b244f760991f45397d14d4ebf38247da75"
 
 [[package]]
 name = "unicode-width"
@@ -878,10 +897,16 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "7dd6e30e90baa6f72411720665d41d89b9a3d039dc45b8faea1ddd07f617f6af"
 
 [[package]]
-name = "vec_map"
-version = "0.8.2"
+name = "unicode-width"
+version = "0.2.2"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "f1bddf1187be692e79c5ffeab891132dfb0f236ed36a43c7ed39f1165ee20191"
+checksum = "b4ac048d71ede7ee76d585517add45da530660ef4390e49b098733c6e897f254"
+
+[[package]]
+name = "utf8parse"
+version = "0.2.2"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "06abde3611657adf66d383f00b093d7faecc7fa57071cce2578660c9f1010821"
 
 [[package]]
 name = "version_check"
@@ -897,9 +922,9 @@ checksum = "ccf3ec651a847eb01de73ccad15eb7d99f80485de043efb2f370cd654f4ea44b"
 
 [[package]]
 name = "wasip2"
-version = "1.0.2+wasi-0.2.9"
+version = "1.0.4+wasi-0.2.12"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "9517f9239f02c069db75e65f174b3da828fe5f5b945c4dd26bd25d89c03ebcf5"
+checksum = "b67efb37e106e55ce722a510d6b5f9c17f083e5fc79afc2badeb12cc313d9487"
 dependencies = [
  "wit-bindgen",
 ]
@@ -910,7 +935,7 @@ version = "0.9.0"
 dependencies = [
  "anyhow",
  "bytes",
- "futures 0.3.31",
+ "futures 0.3.33",
  "maplit",
  "serde",
  "serde_bser",
@@ -926,12 +951,12 @@ version = "0.1.0"
 dependencies = [
  "ahash",
  "anyhow",
+ "clap",
  "duct",
  "jwalk",
  "nix",
  "serde",
  "serde_json",
- "structopt",
  "sysinfo",
  "tabular",
  "tokio",
@@ -1014,7 +1039,7 @@ checksum = "053e2e040ab57b9dc951b72c264860db7eb3b0200ba345b4e4c3b14f67855ddf"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn 2.0.114",
+ "syn 2.0.119",
 ]
 
 [[package]]
@@ -1025,7 +1050,7 @@ checksum = "3f316c4a2570ba26bbec722032c4099d8c8bc095efccdc15688708623367e358"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn 2.0.114",
+ "syn 2.0.119",
 ]
 
 [[package]]
@@ -1162,32 +1187,32 @@ checksum = "d6bbff5f0aada427a1e5a6da5f1f98158182f26556f345ac9e04d36d0ebed650"
 
 [[package]]
 name = "wit-bindgen"
-version = "0.51.0"
+version = "0.57.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "d7249219f66ced02969388cf2bb044a09756a083d0fab1e566056b04d9fbcaa5"
+checksum = "1ebf944e87a7c253233ad6766e082e3cd714b5d03812acc24c318f549614536e"
 
 [[package]]
 name = "zerocopy"
-version = "0.8.33"
+version = "0.8.55"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "668f5168d10b9ee831de31933dc111a459c97ec93225beb307aed970d1372dfd"
+checksum = "b5a105cd7b140f6eeec8acff2ea38135d3cab283ada58540f629fe51e46696eb"
 dependencies = [
  "zerocopy-derive",
 ]
 
 [[package]]
 name = "zerocopy-derive"
-version = "0.8.33"
+version = "0.8.55"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "2c7962b26b0a8685668b671ee4b54d007a67d4eaf05fda79ac0ecf41e32270f1"
+checksum = "0fe976fb70c78cd64cccfe3a6fc142244e8a77b70959b30faf9d0ac37ee228eb"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn 2.0.114",
+ "syn 2.0.119",
 ]
 
 [[package]]
 name = "zmij"
-version = "1.0.15"
+version = "1.0.23"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "94f63c051f4fe3c1509da62131a678643c5b6fbdc9273b2b79d4378ebda003d2"
+checksum = "29666d0abbfad1e3dc4dcf6144730dd3a3ab225bbbdac83319345b1b44ccfc1b"
diff --git a/pkgs/by-name/wa/watchman/fmt-12.2.0-format-header.patch b/pkgs/by-name/wa/watchman/fmt-12.2.0-format-header.patch
new file mode 100644
index 000000000000..1f7e6dda7220
--- /dev/null
+++ b/pkgs/by-name/wa/watchman/fmt-12.2.0-format-header.patch
@@ -0,0 +1,611 @@
+From 2235635249f63e127963b0c8d66b8da20d57363a Mon Sep 17 00:00:00 2001
+From: Daeho Ro <40587651+daeho-ro@users.noreply.github.com>
+Date: Wed, 5 Aug 2026 23:25:44 +0900
+Subject: [PATCH] Include <fmt/format.h> for fmt::format instead of
+ <fmt/core.h>
+
+---
+ watchman/ChildProcess.cpp                 | 2 +-
+ watchman/Client.h                         | 2 +-
+ watchman/ContentHash.cpp                  | 2 +-
+ watchman/CookieSync.cpp                   | 2 +-
+ watchman/Errors.h                         | 2 +-
+ watchman/InMemoryView.cpp                 | 2 +-
+ watchman/LRUCache.h                       | 2 +-
+ watchman/Logging.cpp                      | 2 +-
+ watchman/Options.cpp                      | 2 +-
+ watchman/PathUtils.cpp                    | 2 +-
+ watchman/Poison.cpp                       | 2 +-
+ watchman/ProcessLock.cpp                  | 2 +-
+ watchman/SanityCheck.cpp                  | 2 +-
+ watchman/SignalHandler.cpp                | 2 +-
+ watchman/UserDir.cpp                      | 2 +-
+ watchman/benchmarks/bser.cpp              | 2 +-
+ watchman/bser.h                           | 2 +-
+ watchman/cmds/heapprof.cpp                | 2 +-
+ watchman/cppclient/WatchmanClient.cpp     | 2 +-
+ watchman/cppclient/WatchmanConnection.cpp | 2 +-
+ watchman/fs/FileSystem.cpp                | 2 +-
+ watchman/fs/ParallelWalk.cpp              | 2 +-
+ watchman/fs/UnixDirHandle.cpp             | 2 +-
+ watchman/main.cpp                         | 2 +-
+ watchman/query/GlobTree.cpp               | 2 +-
+ watchman/query/TermRegistry.cpp           | 2 +-
+ watchman/query/intcompare.cpp             | 2 +-
+ watchman/query/parse.cpp                  | 2 +-
+ watchman/query/pcre.cpp                   | 2 +-
+ watchman/query/type.cpp                   | 2 +-
+ watchman/root/init.cpp                    | 2 +-
+ watchman/root/resolve.cpp                 | 2 +-
+ watchman/root/watchlist.cpp               | 2 +-
+ watchman/scm/Git.cpp                      | 2 +-
+ watchman/scm/Mercurial.cpp                | 2 +-
+ watchman/test/ArtTest.cpp                 | 2 +-
+ watchman/test/BserTest.cpp                | 2 +-
+ watchman/thirdparty/jansson/load.cpp      | 2 +-
+ watchman/thirdparty/jansson/value.cpp     | 2 +-
+ watchman/watcher/WatcherRegistry.cpp      | 2 +-
+ watchman/watcher/eden.cpp                 | 2 +-
+ watchman/watchman_string.h                | 2 +-
+ watchman/winbuild/susres.cpp              | 2 +-
+ 43 files changed, 43 insertions(+), 43 deletions(-)
+
+diff --git a/watchman/ChildProcess.cpp b/watchman/ChildProcess.cpp
+index abfb15993529..8ace18c98703 100644
+--- a/watchman/ChildProcess.cpp
++++ b/watchman/ChildProcess.cpp
+@@ -6,7 +6,7 @@
+  */
+ 
+ #include "watchman/ChildProcess.h"
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <folly/ScopeGuard.h>
+ #include <folly/String.h>
+ #include <memory>
+diff --git a/watchman/Client.h b/watchman/Client.h
+index c3f3b9273d64..e5e3f16a3626 100644
+--- a/watchman/Client.h
++++ b/watchman/Client.h
+@@ -7,7 +7,7 @@
+ 
+ #pragma once
+ 
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ 
+ #include <chrono>
+ #include <deque>
+diff --git a/watchman/ContentHash.cpp b/watchman/ContentHash.cpp
+index cdecf02ff67b..3fa84487ac96 100644
+--- a/watchman/ContentHash.cpp
++++ b/watchman/ContentHash.cpp
+@@ -6,7 +6,7 @@
+  */
+ 
+ #include "watchman/ContentHash.h"
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <folly/ScopeGuard.h>
+ #include <string>
+ #include "watchman/Hash.h"
+diff --git a/watchman/CookieSync.cpp b/watchman/CookieSync.cpp
+index 99dcc2692c5b..3e619db9ff5f 100644
+--- a/watchman/CookieSync.cpp
++++ b/watchman/CookieSync.cpp
+@@ -6,7 +6,7 @@
+  */
+ 
+ #include "watchman/CookieSync.h"
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <folly/String.h>
+ #include <exception>
+ #include <optional>
+diff --git a/watchman/Errors.h b/watchman/Errors.h
+index 072628fed1c2..aef90104b84c 100644
+--- a/watchman/Errors.h
++++ b/watchman/Errors.h
+@@ -7,7 +7,7 @@
+ 
+ #pragma once
+ 
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <cstdint>
+ #include <string>
+ #include <system_error>
+diff --git a/watchman/InMemoryView.cpp b/watchman/InMemoryView.cpp
+index 38ea8baa828f..ee2fc79c1a27 100644
+--- a/watchman/InMemoryView.cpp
++++ b/watchman/InMemoryView.cpp
+@@ -6,7 +6,7 @@
+  */
+ 
+ #include "watchman/InMemoryView.h"
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <folly/ScopeGuard.h>
+ #include <algorithm>
+ #include <chrono>
+diff --git a/watchman/LRUCache.h b/watchman/LRUCache.h
+index 89aa9beb8298..e6dcba1cc293 100644
+--- a/watchman/LRUCache.h
++++ b/watchman/LRUCache.h
+@@ -6,7 +6,7 @@
+  */
+ 
+ #pragma once
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <folly/Synchronized.h>
+ #include <folly/futures/Future.h>
+ #include <chrono>
+diff --git a/watchman/Logging.cpp b/watchman/Logging.cpp
+index 7ad66d3723f5..11c56affa73a 100644
+--- a/watchman/Logging.cpp
++++ b/watchman/Logging.cpp
+@@ -15,7 +15,7 @@
+ 
+ #include "watchman/portability/Backtrace.h"
+ 
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <array>
+ #include <limits>
+ #include <optional>
+diff --git a/watchman/Options.cpp b/watchman/Options.cpp
+index 4cae973f92e9..0b8cf659c47a 100644
+--- a/watchman/Options.cpp
++++ b/watchman/Options.cpp
+@@ -6,7 +6,7 @@
+  */
+ 
+ #include "watchman/Options.h"
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <string.h>
+ #include "watchman/CommandRegistry.h"
+ #include "watchman/LogConfig.h"
+diff --git a/watchman/PathUtils.cpp b/watchman/PathUtils.cpp
+index 9712e2e13ba4..fb03b5f6084e 100644
+--- a/watchman/PathUtils.cpp
++++ b/watchman/PathUtils.cpp
+@@ -7,7 +7,7 @@
+ 
+ #include "watchman/PathUtils.h"
+ 
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <folly/Exception.h>
+ #include <folly/String.h>
+ #include <folly/portability/Fcntl.h>
+diff --git a/watchman/Poison.cpp b/watchman/Poison.cpp
+index 65741d5ea321..ee307d7ac2ae 100644
+--- a/watchman/Poison.cpp
++++ b/watchman/Poison.cpp
+@@ -5,7 +5,7 @@
+  * LICENSE file in the root directory of this source tree.
+  */
+ 
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include "watchman/Logging.h"
+ #include "watchman/WatchmanConfig.h"
+ 
+diff --git a/watchman/ProcessLock.cpp b/watchman/ProcessLock.cpp
+index 5cb3ef0ffbc8..960be71530db 100644
+--- a/watchman/ProcessLock.cpp
++++ b/watchman/ProcessLock.cpp
+@@ -7,7 +7,7 @@
+ 
+ #include "ProcessLock.h"
+ 
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <folly/String.h>
+ 
+ #include "watchman/Logging.h"
+diff --git a/watchman/SanityCheck.cpp b/watchman/SanityCheck.cpp
+index f0e430afd3ae..a4ee1eef57dc 100644
+--- a/watchman/SanityCheck.cpp
++++ b/watchman/SanityCheck.cpp
+@@ -5,7 +5,7 @@
+  * LICENSE file in the root directory of this source tree.
+  */
+ 
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <folly/String.h>
+ 
+ #include "watchman/Connect.h"
+diff --git a/watchman/SignalHandler.cpp b/watchman/SignalHandler.cpp
+index 8606b9c4dd85..c2bd56d50a72 100644
+--- a/watchman/SignalHandler.cpp
++++ b/watchman/SignalHandler.cpp
+@@ -5,7 +5,7 @@
+  * LICENSE file in the root directory of this source tree.
+  */
+ 
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include "watchman/Logging.h"
+ #include "watchman/Shutdown.h"
+ 
+diff --git a/watchman/UserDir.cpp b/watchman/UserDir.cpp
+index 50e1c481914b..1e374cf84ab4 100644
+--- a/watchman/UserDir.cpp
++++ b/watchman/UserDir.cpp
+@@ -7,7 +7,7 @@
+ 
+ #include "watchman/UserDir.h"
+ #include <eden/common/utils/StringConv.h>
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <folly/String.h>
+ #include <folly/portability/Unistd.h>
+ #include "watchman/Logging.h"
+diff --git a/watchman/benchmarks/bser.cpp b/watchman/benchmarks/bser.cpp
+index 8c48e6b62a00..2133f3da134c 100644
+--- a/watchman/benchmarks/bser.cpp
++++ b/watchman/benchmarks/bser.cpp
+@@ -7,7 +7,7 @@
+ 
+ #include "watchman/bser.h"
+ #include <benchmark/benchmark.h>
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <random>
+ #include <vector>
+ 
+diff --git a/watchman/bser.h b/watchman/bser.h
+index 92a3a3328b84..49e719fb31a2 100644
+--- a/watchman/bser.h
++++ b/watchman/bser.h
+@@ -7,7 +7,7 @@
+ 
+ #pragma once
+ 
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include "watchman/thirdparty/jansson/jansson.h"
+ 
+ typedef struct bser_ctx {
+diff --git a/watchman/cmds/heapprof.cpp b/watchman/cmds/heapprof.cpp
+index d30c9dcfc4fb..fa0334f939c1 100644
+--- a/watchman/cmds/heapprof.cpp
++++ b/watchman/cmds/heapprof.cpp
+@@ -5,7 +5,7 @@
+  * LICENSE file in the root directory of this source tree.
+  */
+ 
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <folly/String.h>
+ #include <folly/memory/Malloc.h>
+ #include "watchman/Client.h"
+diff --git a/watchman/cppclient/WatchmanClient.cpp b/watchman/cppclient/WatchmanClient.cpp
+index 5331149c42ac..d4fc4536a5db 100644
+--- a/watchman/cppclient/WatchmanClient.cpp
++++ b/watchman/cppclient/WatchmanClient.cpp
+@@ -7,7 +7,7 @@
+ 
+ #include "WatchmanClient.h"
+ 
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <glog/logging.h>
+ 
+ #include <utility>
+diff --git a/watchman/cppclient/WatchmanConnection.cpp b/watchman/cppclient/WatchmanConnection.cpp
+index c041baa41d53..fa6aba15d627 100644
+--- a/watchman/cppclient/WatchmanConnection.cpp
++++ b/watchman/cppclient/WatchmanConnection.cpp
+@@ -9,7 +9,7 @@
+ 
+ #include <cstdlib>
+ 
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ 
+ #include <folly/ExceptionWrapper.h>
+ #include <folly/SocketAddress.h>
+diff --git a/watchman/fs/FileSystem.cpp b/watchman/fs/FileSystem.cpp
+index 7cc159a6bd1c..85fc2c0f6fa1 100644
+--- a/watchman/fs/FileSystem.cpp
++++ b/watchman/fs/FileSystem.cpp
+@@ -6,7 +6,7 @@
+  */
+ 
+ #include "watchman/fs/FileSystem.h"
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <folly/String.h>
+ #include <system_error>
+ #include "watchman/fs/FSDetect.h"
+diff --git a/watchman/fs/ParallelWalk.cpp b/watchman/fs/ParallelWalk.cpp
+index 5a063dbca390..36ecea6826af 100644
+--- a/watchman/fs/ParallelWalk.cpp
++++ b/watchman/fs/ParallelWalk.cpp
+@@ -6,7 +6,7 @@
+  */
+ 
+ #include "watchman/fs/ParallelWalk.h"
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <folly/concurrency/UnboundedQueue.h>
+ #include <folly/executors/CPUThreadPoolExecutor.h>
+ #include <folly/system/HardwareConcurrency.h>
+diff --git a/watchman/fs/UnixDirHandle.cpp b/watchman/fs/UnixDirHandle.cpp
+index 6b644e5fb241..1198182112db 100644
+--- a/watchman/fs/UnixDirHandle.cpp
++++ b/watchman/fs/UnixDirHandle.cpp
+@@ -7,7 +7,7 @@
+ 
+ #include "watchman/fs/DirHandle.h"
+ 
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <folly/String.h>
+ #include <system_error>
+ #include "watchman/Logging.h"
+diff --git a/watchman/main.cpp b/watchman/main.cpp
+index 9511b916b024..4382297b1b21 100644
+--- a/watchman/main.cpp
++++ b/watchman/main.cpp
+@@ -5,7 +5,7 @@
+  * LICENSE file in the root directory of this source tree.
+  */
+ 
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <folly/Exception.h>
+ #include <folly/ScopeGuard.h>
+ #include <folly/Singleton.h>
+diff --git a/watchman/query/GlobTree.cpp b/watchman/query/GlobTree.cpp
+index c771db5225fd..568ee7cec5ef 100644
+--- a/watchman/query/GlobTree.cpp
++++ b/watchman/query/GlobTree.cpp
+@@ -7,7 +7,7 @@
+ 
+ #include "watchman/query/GlobTree.h"
+ 
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <folly/Range.h>
+ 
+ namespace watchman {
+diff --git a/watchman/query/TermRegistry.cpp b/watchman/query/TermRegistry.cpp
+index 4efe2c5b46a0..f2cc1abd9eb4 100644
+--- a/watchman/query/TermRegistry.cpp
++++ b/watchman/query/TermRegistry.cpp
+@@ -6,7 +6,7 @@
+  */
+ 
+ #include "watchman/query/TermRegistry.h"
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include "watchman/CommandRegistry.h"
+ #include "watchman/Errors.h"
+ #include "watchman/query/QueryExpr.h"
+diff --git a/watchman/query/intcompare.cpp b/watchman/query/intcompare.cpp
+index 4b13bb9d3c16..3f308456b718 100644
+--- a/watchman/query/intcompare.cpp
++++ b/watchman/query/intcompare.cpp
+@@ -6,7 +6,7 @@
+  */
+ 
+ #include "watchman/query/intcompare.h"
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include "watchman/Errors.h"
+ #include "watchman/query/FileResult.h"
+ #include "watchman/query/QueryExpr.h"
+diff --git a/watchman/query/parse.cpp b/watchman/query/parse.cpp
+index 90fe43245364..772c1c85e7be 100644
+--- a/watchman/query/parse.cpp
++++ b/watchman/query/parse.cpp
+@@ -5,7 +5,7 @@
+  * LICENSE file in the root directory of this source tree.
+  */
+ 
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ 
+ #include "watchman/CommandRegistry.h"
+ #include "watchman/Errors.h"
+diff --git a/watchman/query/pcre.cpp b/watchman/query/pcre.cpp
+index 0b7abebf397f..34b68700aab3 100644
+--- a/watchman/query/pcre.cpp
++++ b/watchman/query/pcre.cpp
+@@ -5,7 +5,7 @@
+  * LICENSE file in the root directory of this source tree.
+  */
+ 
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <memory>
+ #include "watchman/Errors.h"
+ #include "watchman/fs/FileSystem.h"
+diff --git a/watchman/query/type.cpp b/watchman/query/type.cpp
+index cf87e9f7d601..6a303a684d3b 100644
+--- a/watchman/query/type.cpp
++++ b/watchman/query/type.cpp
+@@ -5,7 +5,7 @@
+  * LICENSE file in the root directory of this source tree.
+  */
+ 
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include "watchman/Errors.h"
+ #include "watchman/fs/FileInformation.h"
+ #include "watchman/query/FileResult.h"
+diff --git a/watchman/root/init.cpp b/watchman/root/init.cpp
+index d8d8f14660b0..979c2f13b9b6 100644
+--- a/watchman/root/init.cpp
++++ b/watchman/root/init.cpp
+@@ -5,7 +5,7 @@
+  * LICENSE file in the root directory of this source tree.
+  */
+ 
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <folly/String.h>
+ #include "watchman/Logging.h"
+ #include "watchman/QueryableView.h"
+diff --git a/watchman/root/resolve.cpp b/watchman/root/resolve.cpp
+index 667de1303b73..3fe5ddc69df3 100644
+--- a/watchman/root/resolve.cpp
++++ b/watchman/root/resolve.cpp
+@@ -5,7 +5,7 @@
+  * LICENSE file in the root directory of this source tree.
+  */
+ 
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <folly/String.h>
+ #include <system_error>
+ #include "watchman/Errors.h"
+diff --git a/watchman/root/watchlist.cpp b/watchman/root/watchlist.cpp
+index ec36b16c64bb..67b3e41e6456 100644
+--- a/watchman/root/watchlist.cpp
++++ b/watchman/root/watchlist.cpp
+@@ -6,7 +6,7 @@
+  */
+ 
+ #include "watchman/root/watchlist.h"
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <folly/Synchronized.h>
+ #include <vector>
+ #include "watchman/QueryableView.h"
+diff --git a/watchman/scm/Git.cpp b/watchman/scm/Git.cpp
+index c92a5a42cd09..39b45c728bee 100644
+--- a/watchman/scm/Git.cpp
++++ b/watchman/scm/Git.cpp
+@@ -6,7 +6,7 @@
+  */
+ 
+ #include "watchman/scm/Git.h"
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <folly/String.h>
+ #include <folly/portability/SysTime.h>
+ #include "watchman/ChildProcess.h"
+diff --git a/watchman/scm/Mercurial.cpp b/watchman/scm/Mercurial.cpp
+index bdb586e73f9b..0952506c4160 100644
+--- a/watchman/scm/Mercurial.cpp
++++ b/watchman/scm/Mercurial.cpp
+@@ -6,7 +6,7 @@
+  */
+ 
+ #include "Mercurial.h"
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <folly/String.h>
+ #include <folly/portability/SysTime.h>
+ #include <chrono>
+diff --git a/watchman/test/ArtTest.cpp b/watchman/test/ArtTest.cpp
+index a1f86034e9c4..05c4d249e6a0 100644
+--- a/watchman/test/ArtTest.cpp
++++ b/watchman/test/ArtTest.cpp
+@@ -5,7 +5,7 @@
+  * LICENSE file in the root directory of this source tree.
+  */
+ 
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <folly/logging/xlog.h>
+ #include <folly/portability/GTest.h>
+ #include <stdio.h>
+diff --git a/watchman/test/BserTest.cpp b/watchman/test/BserTest.cpp
+index 119b4849b5dc..9fb5b2f66883 100644
+--- a/watchman/test/BserTest.cpp
++++ b/watchman/test/BserTest.cpp
+@@ -6,7 +6,7 @@
+  */
+ 
+ #include "watchman/bser.h"
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <folly/ScopeGuard.h>
+ #include <folly/logging/xlog.h>
+ #include <folly/portability/GTest.h>
+diff --git a/watchman/thirdparty/jansson/load.cpp b/watchman/thirdparty/jansson/load.cpp
+index 888588cab88d..c2f29b309b19 100644
+--- a/watchman/thirdparty/jansson/load.cpp
++++ b/watchman/thirdparty/jansson/load.cpp
+@@ -20,7 +20,7 @@
+ 
+ #include <system_error>
+ 
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <folly/String.h>
+ 
+ 
+diff --git a/watchman/thirdparty/jansson/value.cpp b/watchman/thirdparty/jansson/value.cpp
+index 5c241421f650..1ac20171210b 100644
+--- a/watchman/thirdparty/jansson/value.cpp
++++ b/watchman/thirdparty/jansson/value.cpp
+@@ -13,7 +13,7 @@
+ 
+ #include <algorithm>
+ #include <cmath>
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <string>
+ #include <sstream>
+ 
+diff --git a/watchman/watcher/WatcherRegistry.cpp b/watchman/watcher/WatcherRegistry.cpp
+index bf7fcaf8e06a..2384842f50ce 100644
+--- a/watchman/watcher/WatcherRegistry.cpp
++++ b/watchman/watcher/WatcherRegistry.cpp
+@@ -5,7 +5,7 @@
+  * LICENSE file in the root directory of this source tree.
+  */
+ 
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ 
+ #include "watchman/watcher/WatcherRegistry.h"
+ 
+diff --git a/watchman/watcher/eden.cpp b/watchman/watcher/eden.cpp
+index 66bd8f98cf2f..836c88d9f240 100644
+--- a/watchman/watcher/eden.cpp
++++ b/watchman/watcher/eden.cpp
+@@ -6,7 +6,7 @@
+  */
+ 
+ #include <cpptoml.h>
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <folly/ScopeGuard.h>
+ #include <folly/String.h>
+ #include <folly/futures/Future.h>
+diff --git a/watchman/watchman_string.h b/watchman/watchman_string.h
+index 0a653f39eed5..5f03973a90d5 100644
+--- a/watchman/watchman_string.h
++++ b/watchman/watchman_string.h
+@@ -9,7 +9,7 @@
+ 
+ #include "watchman/watchman_system.h"
+ 
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <folly/FBString.h>
+ 
+ #include <stdint.h>
+diff --git a/watchman/winbuild/susres.cpp b/watchman/winbuild/susres.cpp
+index cc686912c10a..fd9306a24976 100644
+--- a/watchman/winbuild/susres.cpp
++++ b/watchman/winbuild/susres.cpp
+@@ -6,7 +6,7 @@
+  */
+ 
+ #include <errno.h>
+-#include <fmt/core.h>
++#include <fmt/format.h>
+ #include <stdio.h>
+ #include <stdlib.h>
+ #include <windows.h>
diff --git a/pkgs/by-name/wa/watchman/glog-0.7.patch b/pkgs/by-name/wa/watchman/glog-0.7.patch
deleted file mode 100644
index 30eaa67b424e..000000000000
--- a/pkgs/by-name/wa/watchman/glog-0.7.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index dd6eec3320..ee74ab0008 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -333,7 +333,7 @@
- find_package(Gflags REQUIRED)
- include_directories(SYSTEM ${GFLAGS_INCLUDE_DIR})
- 
--find_package(Glog REQUIRED)
-+find_package(Glog CONFIG REQUIRED)
- add_compile_definitions(GLOG_NO_ABBREVIATED_SEVERITIES)
- 
- # We indirectly depend on boost.  This logic needs to match
-@@ -479,7 +479,6 @@
- )
- target_include_directories(third_party_deps INTERFACE
-   ${FOLLY_INCLUDE_DIR}
--  ${GLOG_INCLUDE_DIR}
-   ${GFLAGS_INCLUDE_DIR}
-   ${Boost_INCLUDE_DIRS}
- )
diff --git a/pkgs/by-name/wa/watchman/package.nix b/pkgs/by-name/wa/watchman/package.nix
index af8badd634dd..33670c689823 100644
--- a/pkgs/by-name/wa/watchman/package.nix
+++ b/pkgs/by-name/wa/watchman/package.nix
@@ -30,19 +30,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "watchman";
-  version = "2026.01.19.00";
+  version = "2026.07.27.00";
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "watchman";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Eh7IHYEavgVd2p+r1PzQrAdqPD5FlYiTp4TCon55byE=";
+    hash = "sha256-cfx0hRsWDq6NTr8QvnLt/LsZ4Ja8d3lejUSgzsockp4=";
   };
 
-  patches = [
-    ./glog-0.7.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     ninja
@@ -90,6 +86,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  # fmt v12.2.0 changed the definition of its fmt/core.h header to no longer
+  # include fmt/format.h, so we must pull that one in instead. vendored from
+  # https://github.com/facebook/watchman/pull/1348 with a small modification to
+  # the surrounding context in watchman/watcher/eden.cpp to avoid the changes
+  # in 542ccb794647fe7bdeb59db8f54cd434db42bd30.
+  patches = [ ./fmt-12.2.0-format-header.patch ];
+
   postPatch = ''
     patchShebangs .
 
