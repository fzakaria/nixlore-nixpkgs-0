From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pizauth: 1.1.0 -> 1.1.1
Date: Thu, 22 Oct 2026 15:30:06 +0000
Message-ID: <577426.patch.0be96de82ff4@nixpkgs.nixlore.dev>
In-Reply-To: <577426@nixpkgs.nixlore.dev>
References: <577426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577426/commits/0be96de82ff41c34606f16c9c7ca742be70f4af6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ltratt/pizauth/compare/pizauth-1.1.0...pizauth-1.1.1

Changelog: https://github.com/ltratt/pizauth/blob/refs/tags/pizauth-1.1.1/CHANGES.md
---
 pkgs/by-name/pi/pizauth/package.nix         | 25 ++++++++-------------
 pkgs/by-name/pi/pizauth/update-webpki.patch | 25 ---------------------
 2 files changed, 9 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/by-name/pi/pizauth/update-webpki.patch

diff --git a/pkgs/by-name/pi/pizauth/package.nix b/pkgs/by-name/pi/pizauth/package.nix
index 59e54e0951b0..1d067cbc398f 100644
--- a/pkgs/by-name/pi/pizauth/package.nix
+++ b/pkgs/by-name/pi/pizauth/package.nix
@@ -2,7 +2,6 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  fetchpatch2,
   stdenv,
   nix-update-script,
   enableSystemd ? stdenv.hostPlatform.isLinux,
@@ -10,28 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pizauth";
-  version = "1.1.0";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "ltratt";
     repo = "pizauth";
     tag = "pizauth-${finalAttrs.version}";
-    hash = "sha256-VL58v/mBwFwDmF4Xg43bzitcBCsPsEwEaLKqV5X9rpg=";
+    hash = "sha256-TCcOynHygf/120gcI+iLwN9Sj33MkV7C71Vucb63vcc=";
   };
 
-  cargoPatches = [
-    # TODO: Remove once included upstream.
-    (fetchpatch2 {
-      name = "platform-verifier-support.patch";
-      url = "https://github.com/ltratt/pizauth/commit/7baf8abd94c66a102ad2a5e587b1e46dcf48ec5c.patch?full_index=1";
-      hash = "sha256-/Q96fvfVT85v3/iXVQdGvGrbZPamDg8oEa/3/84Anhw=";
-    })
-    # TODO: Remove once upstream updates or drops webpki-roots, see:
-    # https://github.com/ltratt/pizauth/issues/103
-    ./update-webpki.patch
-  ];
-
-  cargoHash = "sha256-juqUaoF6HrD+Chrtucz3Mfnm1CIpEnpMdHexjdaRcbk=";
+  cargoHash = "sha256-8gCzEVPQVu5qoddGN0vkkqm7Zf/LDL6j7RWNC42PEmo=";
 
   buildFeatures = lib.optionals enableSystemd [
     "systemd"
@@ -54,6 +41,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     make PREFIX=$out install ${lib.optionalString enableSystemd "install-systemd"}
   '';
 
+  checkFlags = [
+    # Probably a sandbox issue, see:
+    # https://github.com/ltratt/pizauth/issues/108
+    "--skip=token_renewal"
+  ];
+
   passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=pizauth-(.*)" ]; };
 
   meta = {
diff --git a/pkgs/by-name/pi/pizauth/update-webpki.patch b/pkgs/by-name/pi/pizauth/update-webpki.patch
deleted file mode 100644
index 70bcd8159889..000000000000
--- a/pkgs/by-name/pi/pizauth/update-webpki.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-diff --git a/Cargo.lock b/Cargo.lock
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -1457,8 +1457,8 @@ dependencies = [
- [[package]]
- name = "rustls-webpki"
--version = "0.103.14"
-+version = "0.103.16"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "0527518605e68109d875e248ea259b6758801cf165e4b2c2733ae3b51f12535a"
-+checksum = "4443b1b6d39d7c663139942cc4558262562d2c84123bb6282ef177009ca8b281"
- dependencies = [
-  "ring",
-  "rustls-pki-types",
-@@ -2073,8 +2073,8 @@ dependencies = [
- [[package]]
- name = "webpki-roots"
--version = "1.0.9"
-+version = "1.0.10"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "7dcd9d09a39985f5344844e66b0c530a33843579125f23e21e9f0f220850f22a"
-+checksum = "1c1c8e20c8a38fc7d65abfe74eb7280e4aa667e8eec8bc84996d2874810748d9"
- dependencies = [
-  "rustls-pki-types",
- ]
