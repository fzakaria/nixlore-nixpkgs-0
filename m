From: "iamanaws" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmenu-wpctl: init at 0.1.0
Date: Sun, 09 Nov 2025 07:12:11 +0000
Message-ID: <459986.patch.61c2e4a45584@nixpkgs.nixlore.dev>
In-Reply-To: <459986@nixpkgs.nixlore.dev>
References: <459986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459986/commits/61c2e4a4558427e9ff5a8c02075f127bd039723c
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmenu-wpctl/package.nix | 39 +++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/dm/dmenu-wpctl/package.nix

diff --git a/pkgs/by-name/dm/dmenu-wpctl/package.nix b/pkgs/by-name/dm/dmenu-wpctl/package.nix
new file mode 100644
index 000000000000..42fe6561c9b5
--- /dev/null
+++ b/pkgs/by-name/dm/dmenu-wpctl/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "dmenu-wpctl";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "iamanaws";
+    repo = "dmenu-wpctl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-D0KtmaqTgWajustGI4QrLOj0G9GgMmMGtCShaLJu7lI=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D --target-directory=$out/bin/ ./dmenu-wpctl
+    chmod +x $out/bin/dmenu-wpctl
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Audio/Video control menu for WirePlumber";
+    longDescription = ''
+      Interactive menu interface to manage audio and video devices
+      using wpctl (WirePlumber) and dmenu-compatible programs.
+    '';
+    homepage = "https://github.com/iamanaws/dmenu-wpctl";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ iamanaws ];
+    mainProgram = "dmenu-wpctl";
+    platforms = lib.platforms.linux;
+  };
+})
