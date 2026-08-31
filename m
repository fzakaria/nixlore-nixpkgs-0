From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dusk: init at 0-unstable-2026-04-29
Date: Mon, 31 Aug 2026 00:54:10 +0000
Message-ID: <558209.patch.98300a8c93a1@nixpkgs.nixlore.dev>
In-Reply-To: <558209@nixpkgs.nixlore.dev>
References: <558209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558209/commits/98300a8c93a1cc3c03ef756d30da66c8f808c894
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dusk/package.nix | 70 ++++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/du/dusk/package.nix

diff --git a/pkgs/by-name/du/dusk/package.nix b/pkgs/by-name/du/dusk/package.nix
new file mode 100644
index 000000000000..5f31bdc71b4c
--- /dev/null
+++ b/pkgs/by-name/du/dusk/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  # nativeBuildInputs
+  pkg-config,
+
+  # buildInputs
+  dbus,
+  libconfig,
+  libxcb,
+  libxft,
+  libxinerama,
+  yajl,
+
+  # passthru
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dusk";
+  version = "0-unstable-2026-04-29";
+
+  src = fetchFromGitHub {
+    owner = "bakkeby";
+    repo = "dusk";
+    rev = "4775b91d88859cb314bc710369578eff8ac2a850";
+    hash = "sha256-D82ALoa7Tyquy9qHtavqct/vJq4S574P2ZUG/WGjIYc=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    dbus
+    libconfig
+    libxcb
+    libxft
+    libxinerama
+    yajl
+  ];
+
+  # Place X11 desktop session files in nix store instead of
+  # /usr/share/xsessions
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail /usr/share/xsessions "$out/share/xsessions"
+  '';
+
+  preBuild = ''
+    makeFlagsArray+=(
+      "PREFIX=$out"
+    )
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    homepage = "https://github.com/bakkeby/dusk";
+    description = "DWM fork with workspaces and other features";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "dusk";
+    maintainers = with lib.maintainers; [ evanwporter ];
+  };
+})
