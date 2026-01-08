From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apricots: init at 0.2.9
Date: Thu, 08 Jan 2026 03:11:07 +0000
Message-ID: <477958.patch.61b9d4480565@nixpkgs.nixlore.dev>
In-Reply-To: <477958@nixpkgs.nixlore.dev>
References: <477958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477958/commits/61b9d44805651e4cf2023bec6d08d84c816d5bc6
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apricots/package.nix | 62 ++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/ap/apricots/package.nix

diff --git a/pkgs/by-name/ap/apricots/package.nix b/pkgs/by-name/ap/apricots/package.nix
new file mode 100644
index 000000000000..32bb49059405
--- /dev/null
+++ b/pkgs/by-name/ap/apricots/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+  autoreconfHook,
+  pkg-config,
+  SDL2,
+  openal,
+  alure,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "apricots";
+  version = "0.2.9";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "moggers87";
+    repo = "apricots";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-nIa0a1HO8sShabDWCuDgg+VvcRJbZlaZRsuJB3Dsjfc=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    SDL2.dev
+  ];
+
+  buildInputs = [
+    SDL2
+    openal
+    alure
+  ];
+
+  autoreconfFlags = [
+    "-vfi"
+    "--warnings=none"
+  ];
+
+  postInstall = ''
+    install -Dm644 contrib/apricots.desktop -t "$out/share/applications/"
+    install -Dm644 contrib/desktop-icon.png "$out/share/icons/hicolor/24x24/apps/apricots.png"
+    install -Dm644 AUTHORS ChangeLog NEWS README.md -t "$out/share/doc/apricots/"
+    install -Dm644 COPYING -t "$out/share/licenses/apricots/"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "2D plane shooter game";
+    homepage = "https://codeberg.org/moggers87/apricots";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ Zaczero ];
+    mainProgram = "apricots";
+    platforms = lib.platforms.unix;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+})
