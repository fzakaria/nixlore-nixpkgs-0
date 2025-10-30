From: "Bob Bobber" <bobberb@half-done.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] imapgoose: init at 0.4.2
Date: Thu, 30 Oct 2025 21:07:20 +0000
Message-ID: <457095.patch.4496435b18a2@nixpkgs.nixlore.dev>
In-Reply-To: <457095@nixpkgs.nixlore.dev>
References: <457095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457095/commits/4496435b18a2600ab22a6ca96da8b40ba30d5f25
X-GitHub-Login: bobberb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imapgoose/package.nix | 53 +++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/im/imapgoose/package.nix

diff --git a/pkgs/by-name/im/imapgoose/package.nix b/pkgs/by-name/im/imapgoose/package.nix
new file mode 100644
index 000000000000..e07464412292
--- /dev/null
+++ b/pkgs/by-name/im/imapgoose/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromSourcehut,
+  installShellFiles,
+}:
+buildGoModule rec {
+  pname = "imapgoose";
+  version = "0.4.2";
+
+  src = fetchFromSourcehut {
+    owner = "~whynothugo";
+    repo = "ImapGoose";
+    tag = "v${version}";
+    hash = "sha256-Zu2cHCTl6RyZzndFrLM7xTeD/T3isVerIB8D6vD3jIU=";
+  };
+
+  vendorHash = "sha256-6mh6KsJlijXn+bLzmtJSC4lcYFChQdyBKEjFzbQMIM0=";
+
+  subPackages = [
+    "cmd/imapgoose"
+    "cmd/capcheck"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installManPage imapgoose.1
+    installManPage imapgoose.conf.5
+  '';
+
+  meta = {
+    description = "IMAP to Maildir synchronization tool";
+    longDescription = ''
+      ImapGoose is a daemon that continuously keeps local mailboxes in sync
+      with an IMAP server. It monitors both the IMAP server and local
+      filesystem, immediately synchronizing changes within seconds. Unlike
+      traditional sync tools, ImapGoose is highly optimized to reduce network
+      traffic by leveraging modern IMAP extensions (CONDSTORE, QRESYNC, and
+      NOTIFY) to perform efficient incremental syncs. It can monitor multiple
+      mailboxes per connection and automatically reconnects with exponential
+      back-off when network issues occur.
+    '';
+    homepage = "https://git.sr.ht/~whynothugo/ImapGoose";
+    changelog = "https://git.sr.ht/~whynothugo/ImapGoose/refs/v${version}";
+    license = lib.licenses.isc;
+    platforms = lib.platforms.linux;
+    mainProgram = "imapgoose";
+    maintainers = with lib.maintainers; [
+      bobberb
+    ];
+  };
+}
