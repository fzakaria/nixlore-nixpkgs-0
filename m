From: "Winter Hille" <bunbun@bunbun.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hatsune-miku-cursors: init at 1.2.6
Date: Fri, 06 Mar 2026 02:10:48 +0000
Message-ID: <497052.patch.2f27a658cc68@nixpkgs.nixlore.dev>
In-Reply-To: <497052@nixpkgs.nixlore.dev>
References: <497052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497052/commits/2f27a658cc68a3e7f479e5ea9c2e428f3a215195
X-GitHub-Login: brainlessbitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ha/hatsune-miku-cursors/package.nix       | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ha/hatsune-miku-cursors/package.nix

diff --git a/pkgs/by-name/ha/hatsune-miku-cursors/package.nix b/pkgs/by-name/ha/hatsune-miku-cursors/package.nix
new file mode 100644
index 000000000000..8bec4ea9a555
--- /dev/null
+++ b/pkgs/by-name/ha/hatsune-miku-cursors/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "hatsune-miku-cursors";
+  version = "1.2.6";
+
+  src = fetchFromGitHub {
+    owner = "supermariofps";
+    repo = "hatsune-miku-windows-linux-cursors";
+    tag = finalAttrs.version;
+    hash = "sha256-OQjjOc9VnxJ7tWNmpHIMzNWX6WsavAOkgPwK1XAMwtE=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/icons
+    mv ./miku-cursor-linux $out/share/icons/"Hatsune Miku Cursors"
+  '';
+
+  meta = {
+    description = "Hatsune Miku Cursors for Linux";
+    homepage = "https://github.com/supermariofps/hatsune-miku-windows-linux-cursors";
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ bunbun ];
+  };
+})
