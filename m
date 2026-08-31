From: "Kiran Ostrolenk" <kiran@ostrolenk.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-themes.catppuccin: init at 2.1.3
Date: Mon, 31 Aug 2026 09:34:20 +0000
Message-ID: <558312.patch.635fa06ec0ff@nixpkgs.nixlore.dev>
In-Reply-To: <558312@nixpkgs.nixlore.dev>
References: <558312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558312/commits/635fa06ec0ffdcfd139d60b91b50113303c40e9d
X-GitHub-Login: CardboardTurkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Kiran Ostrolenk <kiran@ostrolenk.co.uk>
---
 .../themes/catppuccin/package.nix             | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/themes/catppuccin/package.nix

diff --git a/pkgs/servers/home-assistant/themes/catppuccin/package.nix b/pkgs/servers/home-assistant/themes/catppuccin/package.nix
new file mode 100644
index 000000000000..5fcad5144fe2
--- /dev/null
+++ b/pkgs/servers/home-assistant/themes/catppuccin/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "catppuccin";
+  version = "2.1.3";
+
+  src = fetchFromGitHub {
+    owner = "catppuccin";
+    repo = "home-assistant";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+m6lWer9a4AwmTgckhSHOKd0Oo6x9N0jjza4/F0ye3E=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dt $out/themes themes/catppuccin.yaml
+    runHook postInstall
+  '';
+
+  passthru.isHomeAssistantTheme = true;
+
+  meta = {
+    description = "Soothing pastel theme for Home Assistant";
+    homepage = "https://github.com/catppuccin/home-assistant";
+    changelog = "https://github.com/catppuccin/home-assistant/releases/tag/v${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.CardboardTurkey ];
+  };
+})
