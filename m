From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asahi-plymouth-theme: init at 0.2
Date: Sat, 09 Aug 2025 20:22:21 +0000
Message-ID: <432344.patch.1c0a031eb76c@nixpkgs.nixlore.dev>
In-Reply-To: <432344@nixpkgs.nixlore.dev>
References: <432344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432344/commits/1c0a031eb76c695acce8df84378ac81fb2e88274
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../as/asahi-plymouth-theme/package.nix       | 53 +++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/as/asahi-plymouth-theme/package.nix

diff --git a/pkgs/by-name/as/asahi-plymouth-theme/package.nix b/pkgs/by-name/as/asahi-plymouth-theme/package.nix
new file mode 100644
index 000000000000..34c4ee614a12
--- /dev/null
+++ b/pkgs/by-name/as/asahi-plymouth-theme/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  plymouth,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "asahi-plymouth-theme";
+  version = "0.2";
+
+  src = fetchFromGitHub {
+    owner = "AsahiLinux";
+    repo = "asahi-plymouth";
+    tag = finalAttrs.version;
+    hash = "sha256-ljb0eTN9vqC8OCh+HsbwO33HvcnORhMP1o+8xV3y/UM=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 asahi/* -t $out/share/plymouth/themes/asahi
+
+    runHook postInstall
+  '';
+
+  fixupPhase = ''
+    runHook preFixup
+
+    substituteInPlace $out/share/plymouth/themes/asahi/asahi.plymouth \
+       --replace-fail "/usr" "$out"
+
+    runHook postFixup
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Plymouth theme for Asahi Linux on Apple Silicon Macs";
+    homepage = "https://github.com/AsahiLinux/asahi-plymouth";
+    license = with lib.licenses; [
+      # Plymouth theme code
+      gpl3Plus
+      # Asahi Linux logo was created by soundflora* and Hector Martin
+      cc-by-sa-40
+    ];
+    maintainers = with lib.maintainers; [ normalcea ];
+    platforms = plymouth.meta.platforms;
+  };
+})
