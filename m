From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pokego: init at 0.5.2
Date: Thu, 20 Aug 2026 20:52:58 +0000
Message-ID: <554818.patch.c99797ae01ae@nixpkgs.nixlore.dev>
In-Reply-To: <554818@nixpkgs.nixlore.dev>
References: <554818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554818/commits/c99797ae01aef6ede257ad09bbfdfdf6a6950f41
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pokego: init at 0.5.2

pokego: init at 0.5.2

pokego: init at 0.5.2
---
 pkgs/by-name/po/pokego/package.nix | 47 ++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/po/pokego/package.nix

diff --git a/pkgs/by-name/po/pokego/package.nix b/pkgs/by-name/po/pokego/package.nix
new file mode 100644
index 000000000000..41d4a7ab9aa4
--- /dev/null
+++ b/pkgs/by-name/po/pokego/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "pokego";
+  version = "0.5.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "rubiin";
+    repo = "pokego";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GBKQ9YV98znhTP9QsvAAyva8dNohFS8dbQ4FAG5IDig=";
+  };
+
+  vendorHash = "sha256-a/YYEMVCqyg76P2Pyfpej46vYQhnnJjicpxNMAZGOVg=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion completions/pokego.bash
+    installShellCompletion completions/pokego.fish
+    installShellCompletion completions/pokego.zsh
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Display Pokémon sprites in color directly in your terminal";
+    homepage = "https://github.com/rubiin/pokego";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "pokego";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ yvnth ];
+  };
+})
