From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shamogu: init at 1.5.0
Date: Tue, 09 Jun 2026 15:02:45 +0000
Message-ID: <529973.patch.07af9f4a3644@nixpkgs.nixlore.dev>
In-Reply-To: <529973@nixpkgs.nixlore.dev>
References: <529973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529973/commits/07af9f4a364472597eabef1b6fe6cea8827360dc
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shamogu/package.nix | 47 +++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/sh/shamogu/package.nix

diff --git a/pkgs/by-name/sh/shamogu/package.nix b/pkgs/by-name/sh/shamogu/package.nix
new file mode 100644
index 000000000000..bbbdd642dc62
--- /dev/null
+++ b/pkgs/by-name/sh/shamogu/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromCodeberg,
+  installShellFiles,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "shamogu";
+  version = "1.5.0";
+
+  src = fetchFromCodeberg {
+    owner = "anaseto";
+    repo = "shamogu";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-d4PtFOVr176JqybKrKXpqNs3j8cDY9ixTkmAh0UV/TQ=";
+  };
+
+  vendorHash = "sha256-wibNLDdykV2psOnJbMKu0EZSrrhKRxrN/OTWXmUz2FM=";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  postInstall = ''
+    installManPage docs/shamogu.6
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Roguelike game focused on tactical movement and careful timing";
+    homepage = "https://anaseto.codeberg.page/games/shamogu/";
+    mainProgram = "shamogu";
+    license = lib.licenses.isc;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
