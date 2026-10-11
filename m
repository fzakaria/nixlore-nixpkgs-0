From: "Henrik Christensen" <henrik@hsctech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] blobl_lsp: init at 0.7.0
Date: Sun, 11 Oct 2026 15:23:26 +0000
Message-ID: <572854.patch.29da028f1a73@nixpkgs.nixlore.dev>
In-Reply-To: <572854@nixpkgs.nixlore.dev>
References: <572854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572854/commits/29da028f1a73f006078f96c4ad6de3747e96b8d2
X-GitHub-Login: henrikschristensen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blobl_lsp/package.nix | 40 +++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/bl/blobl_lsp/package.nix

diff --git a/pkgs/by-name/bl/blobl_lsp/package.nix b/pkgs/by-name/bl/blobl_lsp/package.nix
new file mode 100644
index 000000000000..a694d772530a
--- /dev/null
+++ b/pkgs/by-name/bl/blobl_lsp/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildGo127Module,
+  fetchFromCodeberg,
+  nix-update-script,
+}:
+
+# buildGo127Module: default `go` (1.26) is older than go.mod's `go 1.27.1`.
+buildGo127Module (finalAttrs: {
+  pname = "blobl_lsp";
+  version = "0.7.0";
+
+  src = fetchFromCodeberg {
+    owner = "hsctech";
+    repo = "blobl_lsp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-znnCmcbK3OCEzEotzfbqJxDcrSewmcBXfsjyTLwvKew=";
+  };
+
+  __structuredAttrs = true;
+
+  vendorHash = "sha256-wUHC7ebhY5QQ4UJq183ftN821skKXxu3jitvxEm30Ns=";
+
+  passthru.updateScript = nix-update-script { };
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "Language server for Bento's Bloblang mapping language";
+    homepage = "https://codeberg.org/hsctech/blobl_lsp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ henrikschristensen ];
+    mainProgram = "blobl_lsp";
+    platforms = lib.platforms.all;
+  };
+})
