From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pizauth: update webpki
Date: Thu, 22 Oct 2026 11:36:21 +0000
Message-ID: <577301.patch.b6e0b4e47c0e@nixpkgs.nixlore.dev>
In-Reply-To: <577301@nixpkgs.nixlore.dev>
References: <577301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577301/commits/b6e0b4e47c0e8f3f7336bd421eee10dcfb6f89d7
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pizauth/package.nix         |  8 +++++-
 pkgs/by-name/pi/pizauth/update-webpki.patch | 28 +++++++++++++++++++++
 2 files changed, 35 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/pi/pizauth/update-webpki.patch

diff --git a/pkgs/by-name/pi/pizauth/package.nix b/pkgs/by-name/pi/pizauth/package.nix
index ce5309a303f0..666c982a4812 100644
--- a/pkgs/by-name/pi/pizauth/package.nix
+++ b/pkgs/by-name/pi/pizauth/package.nix
@@ -17,7 +17,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-e9YBeYMC9tfxZoXZi/QBW3FO5V6BAe7RSvVWs7rv0PI=";
   };
 
-  cargoHash = "sha256-9cDVbDCb8vY6KxreyiMX3gp13bXZpxTQOwYbk6TEVpc=";
+  cargoPatches = [
+    # rustls-webpki 0.103.8 -> 0.103.16
+    # webpki-roots 1.0.4 -> 1.0.10
+    ./update-webpki.patch
+  ];
+
+  cargoHash = "sha256-6keatpdXyRql9wvYep7eBHzMJZlkoDbGakoBV52gRAE=";
 
   preConfigure = ''
     substituteInPlace lib/systemd/user/pizauth.service \
diff --git a/pkgs/by-name/pi/pizauth/update-webpki.patch b/pkgs/by-name/pi/pizauth/update-webpki.patch
new file mode 100644
index 000000000000..8885d7671cd4
--- /dev/null
+++ b/pkgs/by-name/pi/pizauth/update-webpki.patch
@@ -0,0 +1,28 @@
+diff --git a/Cargo.lock b/Cargo.lock
+index e26e8e5..44ca41a 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -1057,9 +1057,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "rustls-webpki"
+-version = "0.103.8"
++version = "0.103.16"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "2ffdfa2f5286e2247234e03f680868ac2815974dc39e00ea15adc445d0aafe52"
++checksum = "4443b1b6d39d7c663139942cc4558262562d2c84123bb6282ef177009ca8b281"
+ dependencies = [
+  "ring",
+  "rustls-pki-types",
+@@ -1539,9 +1539,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "webpki-roots"
+-version = "1.0.4"
++version = "1.0.10"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "b2878ef029c47c6e8cf779119f20fcf52bde7ad42a731b2a304bc221df17571e"
++checksum = "1c1c8e20c8a38fc7d65abfe74eb7280e4aa667e8eec8bc84996d2874810748d9"
+ dependencies = [
+  "rustls-pki-types",
+ ]
