From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jabba: init at 0.15.0
Date: Wed, 17 Jun 2026 14:28:57 +0000
Message-ID: <532685.patch.b6667841f8ad@nixpkgs.nixlore.dev>
In-Reply-To: <532685@nixpkgs.nixlore.dev>
References: <532685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532685/commits/b6667841f8ad7bb72155f4ee0bb5f8a229eb8ae7
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jabba/package.nix | 44 +++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ja/jabba/package.nix

diff --git a/pkgs/by-name/ja/jabba/package.nix b/pkgs/by-name/ja/jabba/package.nix
new file mode 100644
index 000000000000..af5e73c7bc0e
--- /dev/null
+++ b/pkgs/by-name/ja/jabba/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "jabba";
+  version = "0.15.0";
+
+  src = fetchFromGitHub {
+    owner = "Jabba-Team";
+    repo = "jabba";
+    tag = finalAttrs.version;
+    hash = "sha256-TE5yr0zy3r2NDIypX+HM8B3n6Lr2+7c46KFd+izweSE=";
+  };
+
+  vendorHash = "sha256-ki+oZsOSmL7ZLMMLQUtPEiScMkwpnDOf58vwfJxVD20=";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Java version manager";
+    homepage = "https://github.com/Jabba-Team/jabba";
+    mainProgram = "jabba";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
