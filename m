From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pizauth: backport platform-verifier support commit and bump webpki
Date: Wed, 21 Oct 2026 18:53:30 +0000
Message-ID: <576950.patch.782a21d6eeae@nixpkgs.nixlore.dev>
In-Reply-To: <576950@nixpkgs.nixlore.dev>
References: <576950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576950/commits/782a21d6eeae9d566c950cba847c59fdaa5ef72b
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.1-sol)
---
 pkgs/by-name/pi/pizauth/package.nix         | 15 ++++++++++++-
 pkgs/by-name/pi/pizauth/update-webpki.patch | 25 +++++++++++++++++++++
 2 files changed, 39 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/pi/pizauth/update-webpki.patch

diff --git a/pkgs/by-name/pi/pizauth/package.nix b/pkgs/by-name/pi/pizauth/package.nix
index a23a84d38ffb..59e54e0951b0 100644
--- a/pkgs/by-name/pi/pizauth/package.nix
+++ b/pkgs/by-name/pi/pizauth/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  fetchpatch2,
   stdenv,
   nix-update-script,
   enableSystemd ? stdenv.hostPlatform.isLinux,
@@ -18,7 +19,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-VL58v/mBwFwDmF4Xg43bzitcBCsPsEwEaLKqV5X9rpg=";
   };
 
-  cargoHash = "sha256-pxzPcieUXE3VOyGNDaeDHUQPayRDZXpW57VWMejlZ4k=";
+  cargoPatches = [
+    # TODO: Remove once included upstream.
+    (fetchpatch2 {
+      name = "platform-verifier-support.patch";
+      url = "https://github.com/ltratt/pizauth/commit/7baf8abd94c66a102ad2a5e587b1e46dcf48ec5c.patch?full_index=1";
+      hash = "sha256-/Q96fvfVT85v3/iXVQdGvGrbZPamDg8oEa/3/84Anhw=";
+    })
+    # TODO: Remove once upstream updates or drops webpki-roots, see:
+    # https://github.com/ltratt/pizauth/issues/103
+    ./update-webpki.patch
+  ];
+
+  cargoHash = "sha256-juqUaoF6HrD+Chrtucz3Mfnm1CIpEnpMdHexjdaRcbk=";
 
   buildFeatures = lib.optionals enableSystemd [
     "systemd"
diff --git a/pkgs/by-name/pi/pizauth/update-webpki.patch b/pkgs/by-name/pi/pizauth/update-webpki.patch
new file mode 100644
index 000000000000..70bcd8159889
--- /dev/null
+++ b/pkgs/by-name/pi/pizauth/update-webpki.patch
@@ -0,0 +1,25 @@
+diff --git a/Cargo.lock b/Cargo.lock
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -1457,8 +1457,8 @@ dependencies = [
+ [[package]]
+ name = "rustls-webpki"
+-version = "0.103.14"
++version = "0.103.16"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "0527518605e68109d875e248ea259b6758801cf165e4b2c2733ae3b51f12535a"
++checksum = "4443b1b6d39d7c663139942cc4558262562d2c84123bb6282ef177009ca8b281"
+ dependencies = [
+  "ring",
+  "rustls-pki-types",
+@@ -2073,8 +2073,8 @@ dependencies = [
+ [[package]]
+ name = "webpki-roots"
+-version = "1.0.9"
++version = "1.0.10"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "7dcd9d09a39985f5344844e66b0c530a33843579125f23e21e9f0f220850f22a"
++checksum = "1c1c8e20c8a38fc7d65abfe74eb7280e4aa667e8eec8bc84996d2874810748d9"
+ dependencies = [
+  "rustls-pki-types",
+ ]
