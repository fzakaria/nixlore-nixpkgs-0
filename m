From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rumno: init at 0-unstable-2025-08-13
Date: Thu, 14 Aug 2025 02:28:07 +0000
Message-ID: <433540.patch.b822353e11d7@nixpkgs.nixlore.dev>
In-Reply-To: <433540@nixpkgs.nixlore.dev>
References: <433540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433540/commits/b822353e11d7ceafe74cc5eec70de5562908313c
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rumno/package.nix | 55 +++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ru/rumno/package.nix

diff --git a/pkgs/by-name/ru/rumno/package.nix b/pkgs/by-name/ru/rumno/package.nix
new file mode 100644
index 000000000000..561627b2bdb8
--- /dev/null
+++ b/pkgs/by-name/ru/rumno/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitLab,
+  pkg-config,
+  dbus,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  cairo,
+  atk,
+  pango,
+  harfbuzz,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "rumno";
+  version = "0-unstable-2025-08-13";
+
+  src = fetchFromGitLab {
+    owner = "ivanmalison";
+    repo = "rumno";
+    rev = "a70bf6f05976b07ae5fdced2ab80d2b9e684fb92";
+    hash = "sha256-reJIYlTR6fI42EcYGwb5BmEPVtls+s1+mFd7/34oXBw=";
+  };
+
+  cargoHash = "sha256-z9nGePcVc+RPSMPb7CAPOfUMoVlP1MKo57aVFkd1DmE=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    dbus
+    gdk-pixbuf
+    glib
+    gtk3
+    cairo
+    atk
+    pango
+    harfbuzz
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Visual pop-up notification manager";
+    homepage = "https://gitlab.com/ivanmalison/rumno";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ imalison ];
+    mainProgram = "rumno";
+    platforms = lib.platforms.linux;
+  };
+}
