From: "Ivy Pierlot" <ivyp@outlook.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanata-tray: init at 0.7.1
Date: Thu, 06 Nov 2025 01:01:31 +0000
Message-ID: <458994.patch.708ffb66ab85@nixpkgs.nixlore.dev>
In-Reply-To: <458994@nixpkgs.nixlore.dev>
References: <458994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458994/commits/708ffb66ab856ae04132331dde8bcfae740ea5a7
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanata-tray/package.nix | 59 +++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/ka/kanata-tray/package.nix

diff --git a/pkgs/by-name/ka/kanata-tray/package.nix b/pkgs/by-name/ka/kanata-tray/package.nix
new file mode 100644
index 000000000000..6c3e101361a8
--- /dev/null
+++ b/pkgs/by-name/ka/kanata-tray/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  makeWrapper,
+  libayatana-appindicator,
+  gtk3,
+  stdenv,
+  pkg-config,
+}:
+buildGoModule (finalAttrs: {
+  pname = "kanata-tray";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "rszyma";
+    repo = "kanata-tray";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-IR8mWt8pLBZ24+6xY8OBFRYAYLwcRKfbGTAE0bOcLuk=";
+  };
+
+  vendorHash = "sha256-tW8NszrttoohW4jExWxI1sNxRqR8PaDztplIYiDoOP8=";
+
+  flags = [ "-trimpath" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.buildVersion=${finalAttrs.version}"
+    "-X main.buildHash=${finalAttrs.src.rev}"
+  ];
+  nativeBuildInputs = lib.optional stdenv.isLinux pkg-config;
+
+  buildInputs = [
+    makeWrapper
+  ]
+  ++ lib.optionals stdenv.isLinux [
+    libayatana-appindicator
+    gtk3
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/kanata-tray \
+    --run 'export KANATA_TRAY_LOG_DIR=''${KANATA_TRAY_LOG_DIR-$HOME/.cache}' \
+    --prefix PATH : $out/bin
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Tray Icon for Kanata";
+    homepage = "https://github.com/rszyma/kanata-tray";
+    changelog = "https://github.com/rszyma/kanata-tray/releases/tag/v${finalAttrs.version}";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ auscyber ];
+    platforms = platforms.unix;
+  };
+})
