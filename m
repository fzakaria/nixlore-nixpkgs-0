From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.layout-card: init at 2.4.7
Date: Mon, 19 Oct 2026 11:24:43 +0000
Message-ID: <575960.patch.efa51d21baaf@nixpkgs.nixlore.dev>
In-Reply-To: <575960@nixpkgs.nixlore.dev>
References: <575960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575960/commits/efa51d21baafef1be7c7457ff15c78352370552f
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../layout-card/package.nix                   | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/layout-card/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/layout-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/layout-card/package.nix
new file mode 100644
index 000000000000..dd6f48e79b35
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/layout-card/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "layout-card";
+  version = "2.4.7";
+
+  src = fetchFromGitHub {
+    owner = "thomasloven";
+    repo = "lovelace-layout-card";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xni9cTgv5rdpr+Oo4Zh/d/2ERMiqDiTFGAiXEnigqjc=";
+  };
+
+  npmDepsHash = "sha256-Nmi51kCj/e9A0PmO/DIvOplgBnQzIEmCbuM5HjmdKGw=";
+
+  # drop the prebuilt bundle checked into the repo, so the build regenerates it
+  postPatch = ''
+    rm layout-card.js
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 layout-card.js $out/layout-card.js
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Get more control over the placement of lovelace cards";
+    homepage = "https://github.com/thomasloven/lovelace-layout-card";
+    changelog = "https://github.com/thomasloven/lovelace-layout-card/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ charludo ];
+  };
+})
