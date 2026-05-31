From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evernote2md: init at 0.22.2
Date: Sun, 31 May 2026 11:13:42 +0000
Message-ID: <526298.patch.16301b6ba2bf@nixpkgs.nixlore.dev>
In-Reply-To: <526298@nixpkgs.nixlore.dev>
References: <526298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526298/commits/16301b6ba2bf4fdfbd41b4a02fbb4c6b5e304933
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evernote2md/package.nix | 36 +++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ev/evernote2md/package.nix

diff --git a/pkgs/by-name/ev/evernote2md/package.nix b/pkgs/by-name/ev/evernote2md/package.nix
new file mode 100644
index 000000000000..bceb4137969d
--- /dev/null
+++ b/pkgs/by-name/ev/evernote2md/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "evernote2md";
+  version = "0.22.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "wormi4ok";
+    repo = "evernote2md";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-y8Nc+rqjtVR7z9kPZZ/bZUPlmPwePCW8UmGwxxKm2J0=";
+  };
+
+  vendorHash = "sha256-AbfnxH5Xy+3ZYd74qig9ado9Nn/bqPrDEW9IfsYr+Sk=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "Convert Evernote .enex files to Markdown";
+    homepage = "https://github.com/wormi4ok/evernote2md";
+    changelog = "https://github.com/wormi4ok/evernote2md/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tbutter ];
+    mainProgram = "evernote2md";
+  };
+})
