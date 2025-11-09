From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] clash-rs: 0.9.1 -> 0.9.2
Date: Sun, 09 Nov 2025 07:54:00 +0000
Message-ID: <459995.patch.f720bb249275@nixpkgs.nixlore.dev>
In-Reply-To: <459995@nixpkgs.nixlore.dev>
References: <459995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459995/commits/f720bb2492750ec820dc50f595e94e36954704ff
X-GitHub-Login: val-mzn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clash-rs/Cargo.patch | 26 +++++++++++++-------------
 pkgs/by-name/cl/clash-rs/package.nix |  6 +++---
 2 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/cl/clash-rs/Cargo.patch b/pkgs/by-name/cl/clash-rs/Cargo.patch
index 9c1141bdb9e9..dac558bce3e0 100644
--- a/pkgs/by-name/cl/clash-rs/Cargo.patch
+++ b/pkgs/by-name/cl/clash-rs/Cargo.patch
@@ -1,24 +1,24 @@
 --- a/Cargo.lock
 +++ b/Cargo.lock
-@@ -1250,7 +1250,7 @@
+@@ -1249,7 +1249,7 @@
   "sha2",
   "shadowquic",
   "shadowsocks",
 - "smoltcp 0.12.0 (git+https://github.com/smoltcp-rs/smoltcp.git?rev=ac32e64)",
-+ "smoltcp 0.12.0",
-  "socket2 0.6.0",
++ "smoltcp",
+  "sock2proc",
+  "socket2 0.6.1",
   "tempfile",
-  "thiserror 2.0.17",
-@@ -4096,7 +4096,7 @@
+@@ -4234,7 +4234,7 @@
   "etherparse 0.16.0",
   "futures",
   "rand 0.8.5",
 - "smoltcp 0.12.0 (registry+https://github.com/rust-lang/crates.io-index)",
-+ "smoltcp 0.12.0",
++ "smoltcp",
   "spin 0.9.8",
   "tokio",
   "tokio-util",
-@@ -6487,20 +6487,6 @@
+@@ -6632,20 +6632,6 @@
  ]
  
  [[package]]
@@ -36,15 +36,15 @@
 -]
 -
 -[[package]]
- name = "socket2"
- version = "0.4.10"
- source = "registry+https://github.com/rust-lang/crates.io-index"
-@@ -8792,7 +8778,7 @@
+ name = "sock2proc"
+ version = "0.1.0"
+ source = "git+https://github.com/Watfaq/sock2proc.git?rev=1097e6b#1097e6ba692025f80567446e0035af1222f5231f"
+@@ -8964,7 +8950,7 @@
   "netstack-lwip",
   "netstack-smoltcp",
   "rand 0.9.2",
 - "smoltcp 0.12.0 (registry+https://github.com/rust-lang/crates.io-index)",
-+ "smoltcp 0.12.0",
-  "socket2 0.6.0",
++ "smoltcp",
+  "socket2 0.6.1",
   "tokio",
   "tracing",
diff --git a/pkgs/by-name/cl/clash-rs/package.nix b/pkgs/by-name/cl/clash-rs/package.nix
index 05a379a7fb13..4ce8bb9bbd8f 100644
--- a/pkgs/by-name/cl/clash-rs/package.nix
+++ b/pkgs/by-name/cl/clash-rs/package.nix
@@ -10,16 +10,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "clash-rs";
-  version = "0.9.1";
+  version = "0.9.2";
 
   src = fetchFromGitHub {
     owner = "Watfaq";
     repo = "clash-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-asD7veAYdIF5biCbSXYvAyW/qBra3tvON9TQYCw6nB8=";
+    hash = "sha256-FFbRopIaAOpfb+Wbj+EUXRr89EQE108h8OMn+fpL+ew=";
   };
 
-  cargoHash = "sha256-9zCQKxkjiskkBGxfnq2ANpqWobs+UJ5qCsbME2Z7GY4=";
+  cargoHash = "sha256-JYvITscH1K6xLE6XZpMrEFZWcbue7x7xuPxVQW/Vjb0=";
 
   cargoPatches = [ ./Cargo.patch ];
 
