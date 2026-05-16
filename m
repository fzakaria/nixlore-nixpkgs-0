From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordle-cli: init at 1.0.9
Date: Sat, 16 May 2026 10:57:53 +0000
Message-ID: <520839.patch.3be085c158db@nixpkgs.nixlore.dev>
In-Reply-To: <520839@nixpkgs.nixlore.dev>
References: <520839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520839/commits/3be085c158db2b71fd446c5c6b8d1d864af1e4db
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wordle-cli/package.nix | 34 ++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/wo/wordle-cli/package.nix

diff --git a/pkgs/by-name/wo/wordle-cli/package.nix b/pkgs/by-name/wo/wordle-cli/package.nix
new file mode 100644
index 000000000000..a0ae8a30d799
--- /dev/null
+++ b/pkgs/by-name/wo/wordle-cli/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "wordle-cli";
+  version = "1.0.9";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "nimblebun";
+    repo = "wordle-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pJJiGUN1qflCQw+gSEEg8Q1HeTXaC1jgmHYoAbLk/Co=";
+  };
+
+  vendorHash = "sha256-+8SIvfQ50FvyNl3ECzgQFFydE1UcQfJrcmApK7Zq3Lc=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Play Wordle in your command line";
+    homepage = "https://github.com/nimblebun/wordle-cli";
+    mainProgram = "wordle-cli";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
