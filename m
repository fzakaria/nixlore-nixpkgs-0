From: "Akihiro Saiki" <sk@myuu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tcardgen: init at v0.10.0
Date: Wed, 14 Jan 2026 14:47:11 +0000
Message-ID: <480053.patch.3b24a2eb54b3@nixpkgs.nixlore.dev>
In-Reply-To: <480053@nixpkgs.nixlore.dev>
References: <480053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480053/commits/3b24a2eb54b3442cd027d503b303cc0bd9c0dbf4
X-GitHub-Login: Nanamiiiii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcardgen/package.nix | 32 ++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/tc/tcardgen/package.nix

diff --git a/pkgs/by-name/tc/tcardgen/package.nix b/pkgs/by-name/tc/tcardgen/package.nix
new file mode 100644
index 000000000000..04e086856d31
--- /dev/null
+++ b/pkgs/by-name/tc/tcardgen/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+
+buildGoModule rec {
+  pname = "tcardgen";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "Ladicle";
+    repo = "tcardgen";
+    tag = "v${version}";
+    hash = "sha256-q0w1NAE+Du1CbdmiAQ5oP4GOLvqI5hUboRUdYWl9vN8=";
+  };
+
+  vendorHash = "sha256-X39L1jDlgdwMALzsVIUBocqxvamrb+M5FZkDCkI5XCc=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "TwitterCard(OGP) image generator for Hugo posts";
+    homepage = "https://github.com/Ladicle/tcardgen";
+    license = lib.licenses.mit;
+    mainProgram = "tcardgen";
+    maintainers = with lib.maintainers; [ nanamiiiii ];
+  };
+}
