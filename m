From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chessh: init at 0.1.0
Date: Wed, 25 Mar 2026 02:04:26 +0000
Message-ID: <503218.patch.8cce2b6ad19c@nixpkgs.nixlore.dev>
In-Reply-To: <503218@nixpkgs.nixlore.dev>
References: <503218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503218/commits/8cce2b6ad19c45abc853af08357667a82a6dbe99
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chessh/package.nix | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ch/chessh/package.nix

diff --git a/pkgs/by-name/ch/chessh/package.nix b/pkgs/by-name/ch/chessh/package.nix
new file mode 100644
index 000000000000..adb3540523a0
--- /dev/null
+++ b/pkgs/by-name/ch/chessh/package.nix
@@ -0,0 +1,33 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "chessh";
+  version = "0.1.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "rasjonell";
+    repo = "chessh";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QRHNFTmfefg/sXC44RrMkdiwUcD6/J4UuMokawJpkdA=";
+  };
+
+  vendorHash = "sha256-EwzDuMLfHqHmLOM48PQttVBVvuJ+r9mXr6FYkOZScZk=";
+
+  ldflags = [ "-s" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "SSH server that hosts multiplayer chess games in the terminal";
+    homepage = "https://github.com/rasjonell/chessh";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "chessh";
+  };
+})
