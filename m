From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerogramme: fix test race condition in rfc3691_imapext_unselect
Date: Sun, 22 Nov 2026 05:25:04 +0000
Message-ID: <591596.patch.95e36c770212@nixpkgs.nixlore.dev>
In-Reply-To: <591596@nixpkgs.nixlore.dev>
References: <591596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591596/commits/95e36c77021238d1482d4318112844bb58bcdd8c
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../aerogramme/fix-unselect-test-race.patch   | 21 +++++++++++++++++++
 pkgs/by-name/ae/aerogramme/package.nix        |  6 ++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ae/aerogramme/fix-unselect-test-race.patch

diff --git a/pkgs/by-name/ae/aerogramme/fix-unselect-test-race.patch b/pkgs/by-name/ae/aerogramme/fix-unselect-test-race.patch
new file mode 100644
index 000000000000..990a06544baa
--- /dev/null
+++ b/pkgs/by-name/ae/aerogramme/fix-unselect-test-race.patch
@@ -0,0 +1,21 @@
+--- a/aerogramme/tests/behavior.rs
++++ b/aerogramme/tests/behavior.rs
+@@ -1176,15 +1176,15 @@
+     common::aerogramme_provider_daemon_dev(|imap_socket, lmtp_socket, _dav_socket| {
+         connect(imap_socket).context("server says hello")?;
+
+-        lmtp_handshake(lmtp_socket).context("handshake lmtp done")?;
+-        lmtp_deliver_email(lmtp_socket, Email::Basic).context("mail delivered successfully")?;
+-
+         capability(imap_socket, Extension::Unselect).context("check server capabilities")?;
+         login(imap_socket, Account::Alice).context("login test")?;
+         let select_res =
+             select(imap_socket, Mailbox::Inbox, SelectMod::None).context("select inbox")?;
+         assert!(select_res.contains("* 0 EXISTS"));
+
++        lmtp_handshake(lmtp_socket).context("handshake lmtp done")?;
++        lmtp_deliver_email(lmtp_socket, Email::Basic).context("mail delivered successfully")?;
++
+         noop_exists(imap_socket, 1).context("noop loop must detect a new email")?;
+         store(
+             imap_socket,
diff --git a/pkgs/by-name/ae/aerogramme/package.nix b/pkgs/by-name/ae/aerogramme/package.nix
index b96597d60de2..e169d7e75550 100644
--- a/pkgs/by-name/ae/aerogramme/package.nix
+++ b/pkgs/by-name/ae/aerogramme/package.nix
@@ -30,6 +30,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail "https://git.deuxfleurs.fr/Deuxfleurs/garage.git" "https://github.com/deuxfleurs-org/garage.git"
   '';
 
+  patches = [
+    # remove once https://git.deuxfleurs.fr/Deuxfleurs/aerogramme/pulls/211 is available
+    # not using fetchpatch because git.deuxfleurs.fr frequently times out.
+    ./fix-unselect-test-race.patch
+  ];
+
   cargoHash = "sha256-oJS/OCDcjW9eLprr43uQByNv/p8z3Dh+D2ItgazP74g=";
 
   nativeBuildInputs = [ pkg-config ];
