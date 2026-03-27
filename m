From: "Vladyslav Burzakovskyy" <vladislav.burzakovskij@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stochos: init at 0.2.0
Date: Fri, 27 Mar 2026 19:22:49 +0000
Message-ID: <504208.patch.4293b82af418@nixpkgs.nixlore.dev>
In-Reply-To: <504208@nixpkgs.nixlore.dev>
References: <504208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504208/commits/4293b82af41809177e14354816aa7546b201152f
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stochos/package.nix | 38 +++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/st/stochos/package.nix

diff --git a/pkgs/by-name/st/stochos/package.nix b/pkgs/by-name/st/stochos/package.nix
new file mode 100644
index 000000000000..1bee19b608e1
--- /dev/null
+++ b/pkgs/by-name/st/stochos/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  wayland,
+  withWayland ? true,
+  withX11 ? true,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "stochos";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "museslabs";
+    repo = "stochos";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6Z7oIhlAXrRy6lpXqcTlYqWxlHuypVEXK+yho2ziQEU=";
+  };
+
+  cargoHash = "sha256-Rx8U1NPC2jERzI2nBfZhUxzUFYaaVc+PcbC6t3OMXQo=";
+
+  buildNoDefaultFeatures = true;
+  buildFeatures = lib.optional withWayland "wayland" ++ lib.optional withX11 "x11";
+
+  nativeBuildInputs = lib.optional withWayland pkg-config;
+  buildInputs = lib.optional withWayland wayland;
+
+  meta = {
+    description = "Keyboard-driven mouse control overlay for Wayland and X11";
+    homepage = "https://github.com/museslabs/stochos";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ mrmebelman ];
+    mainProgram = "stochos";
+    platforms = lib.platforms.linux;
+  };
+})
