From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] afx: init at 0.2.2
Date: Wed, 25 Nov 2026 18:06:45 +0000
Message-ID: <593202.patch.0e11fa266cd1@nixpkgs.nixlore.dev>
In-Reply-To: <593202@nixpkgs.nixlore.dev>
References: <593202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593202/commits/0e11fa266cd1e52ac0ed40c126baf2825e195a01
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/af/afx/package.nix | 49 +++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/af/afx/package.nix

diff --git a/pkgs/by-name/af/afx/package.nix b/pkgs/by-name/af/afx/package.nix
new file mode 100644
index 000000000000..aa6a4d627229
--- /dev/null
+++ b/pkgs/by-name/af/afx/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "afx";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "babarot";
+    repo = "afx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-a3HGMszC4Ls4w8bEtbtfYWSv/n+q39o0Vnj/XDeJ5Pg=";
+  };
+
+  vendorHash = "sha256-tlZK539TvwZ3w28tcBd0YW8cAnxBd0FaYvaoM7JXzUo=";
+
+  __structuredAttrs = true;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/babarot/afx/cmd.Version=v${finalAttrs.version}"
+    "-X github.com/babarot/afx/cmd.BuildTag=v${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+  preInstallCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Package manager for command-line tools and shell plugins";
+    homepage = "https://github.com/babarot/afx";
+    changelog = "https://github.com/babarot/afx/releases/tag/${finalAttrs.src.tag}";
+    mainProgram = "afx";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
