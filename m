From: "Darks1de" <git@darks1de.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] htb-toolkit: readded
Date: Wed, 25 Nov 2026 21:46:48 +0000
Message-ID: <593311.patch.6b88348920a5@nixpkgs.nixlore.dev>
In-Reply-To: <593311@nixpkgs.nixlore.dev>
References: <593311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593311/commits/6b88348920a515a666daf2b9dac0197e22302730
X-GitHub-Login: Darks1de42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/htb-toolkit/package.nix | 67 +++++++++++++++++++++++++
 pkgs/top-level/aliases.nix              |  1 -
 2 files changed, 67 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ht/htb-toolkit/package.nix

diff --git a/pkgs/by-name/ht/htb-toolkit/package.nix b/pkgs/by-name/ht/htb-toolkit/package.nix
new file mode 100644
index 000000000000..04371722431d
--- /dev/null
+++ b/pkgs/by-name/ht/htb-toolkit/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  pkg-config,
+  openssl,
+  stdenv,
+  coreutils,
+  gnome-keyring,
+  libsecret,
+  openvpn,
+  gzip,
+  killall,
+}:
+rustPlatform.buildRustPackage {
+  pname = "htb-toolkit";
+  version = "0-unstable-2026-10-30";
+
+  src = fetchFromGitHub {
+    owner = "Athena-OS";
+    repo = "htb-toolkit";
+    rev = "07ed6e36c47fda386b5fdb138d57e92cbcfc5206";
+    sha256 = "sha256-SlXpFn3Aim+EN95aLD36Ez+PiPyto1tPKs4Vu6bg/5U=";
+  };
+
+  cargoHash = "sha256-ReEe8pyW66GXIPwAy6IKsFEAUjxHmzw5mj21i/h4quQ=";
+
+  # Patch to disable prompt change of the shell when a target machine is run. Needed due to Nix declarative nature
+  # Patches are disabled for 1.0.0 as the shell prompt feature was refactored
+  patches = [
+    # ./disable-shell-prompt-change.patch
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    gnome-keyring
+  ];
+
+  postPatch = ''
+    substituteInPlace src/utils.rs \
+      --replace-fail "\"base64\"" "\"${coreutils}/bin/base64\"" \
+      --replace-fail "\"gunzip\"" "\"${gzip}/bin/gunzip\""
+    substituteInPlace src/appkey.rs \
+      --replace-fail secret-tool ${lib.getExe libsecret}
+    substituteInPlace src/vpn.rs \
+      --replace-fail "arg(\"openvpn\")" "arg(\"${openvpn}/bin/openvpn\")" \
+      --replace-fail "arg(\"killall\")" "arg(\"${killall}/bin/killall\")"
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Play Hack The Box directly on your system";
+    mainProgram = "htb-toolkit";
+    homepage = "https://github.com/Athena-OS/htb-toolkit";
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+    license = lib.licenses.gpl3Plus;
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 199fa1718531..15fcd8c1f08f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1259,7 +1259,6 @@ mapAliases {
   hpmyroom = throw "hpmyroom has been removed because it has been marked as broken since May 2024."; # Added 2025-10-11
   hpp-fcl = throw "'hpp-fcl' has been renamed to/replaced by 'coal'"; # Converted to throw 2025-10-27
   hspellDicts = throw "'hspellDicts' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
-  htb-toolkit = throw "'htb-toolkit' has been removed as its upstream repository was deleted."; # Added 2026-09-04
   hterm = throw "'hterm' has been removed as it depended on the deprecated GTK 2 engine."; # Added 2026-08-13
   http-prompt = throw "'http-prompt' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-26
   httperf = throw "'httperf' has been removed as it was unmaintained and broken"; # Added 2026-05-04
