From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanarenshu: init at 0.1.1
Date: Wed, 01 Jul 2026 21:45:27 +0000
Message-ID: <537590.patch.39f2b84e475d@nixpkgs.nixlore.dev>
In-Reply-To: <537590@nixpkgs.nixlore.dev>
References: <537590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537590/commits/39f2b84e475de8928882c4c0579ba279b0553f18
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nuixyz/kanarenshu

Assisted-by: nix-init
---
 pkgs/by-name/ka/kanarenshu/package.nix | 39 ++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ka/kanarenshu/package.nix

diff --git a/pkgs/by-name/ka/kanarenshu/package.nix b/pkgs/by-name/ka/kanarenshu/package.nix
new file mode 100644
index 000000000000..27b39c78ed7c
--- /dev/null
+++ b/pkgs/by-name/ka/kanarenshu/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "kanarenshu";
+  version = "0.1.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "nuixyz";
+    repo = "kanarenshu";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ea3wDS5AsXXFvhff3RoYj1HTcVrUq3Cd4Vjz80R2seI=";
+  };
+
+  vendorHash = "sha256-ES9+l6aDY8Y38yi4ufw2bpBPCW58L2oSlfXzh1TWGRE=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${finalAttrs.version}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Minimal TUI application to practise Japanese from the terminal";
+    homepage = "https://github.com/nuixyz/kanarenshu";
+    changelog = "https://github.com/nuixyz/kanarenshu/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Br1ght0ne ];
+    platforms = lib.platforms.unix;
+    mainProgram = "kanarenshu";
+  };
+})
