From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] steam-haptics-singer: init at 1.11.3
Date: Sun, 24 May 2026 18:53:59 +0000
Message-ID: <523723.patch.ab0c8093fae6@nixpkgs.nixlore.dev>
In-Reply-To: <523723@nixpkgs.nixlore.dev>
References: <523723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523723/commits/ab0c8093fae6ff72aa75981d92147cc4b4d29ebe
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../st/steam-haptics-singer/package.nix       | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/st/steam-haptics-singer/package.nix

diff --git a/pkgs/by-name/st/steam-haptics-singer/package.nix b/pkgs/by-name/st/steam-haptics-singer/package.nix
new file mode 100644
index 000000000000..d7cd242c1cc8
--- /dev/null
+++ b/pkgs/by-name/st/steam-haptics-singer/package.nix
@@ -0,0 +1,42 @@
+{
+  fetchFromGitHub,
+  hidapi,
+  lib,
+  libusb1,
+  pkg-config,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "steam-haptics-singer";
+  version = "1.11.3";
+
+  src = fetchFromGitHub {
+    owner = "CrazyCritic89";
+    repo = "SteamHapticsSinger";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5BhhPgQd36OHMuRsQstPR5Az4uH0uaZ6wyP2PlNWQ70=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    hidapi
+    libusb1
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 steam-haptics-singer $out/bin/steam-haptics-singer
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Program to play MIDI files using haptics from Steam hardware";
+    homepage = "https://github.com/CrazyCritic89/SteamHapticsSinger";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ PopeRigby ];
+    mainProgram = "steam-haptics-singer";
+    platforms = lib.platforms.linux;
+  };
+})
