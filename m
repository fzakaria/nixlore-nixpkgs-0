From: "Jeppe Wolff Johansen" <JeppeToftlund@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gameconf: init at v1.0.0
Date: Fri, 24 Jul 2026 11:19:46 +0000
Message-ID: <545202.patch.bbe4619ec67b@nixpkgs.nixlore.dev>
In-Reply-To: <545202@nixpkgs.nixlore.dev>
References: <545202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545202/commits/bbe4619ec67bc1249fcc299b404637e6a8248ab8
X-GitHub-Login: JeppeToftlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gameconf is a tool for exporting and importing game configs eg. launch
options or proton version.
The goal is to make it easier to get started gaming on linux
---
 pkgs/by-name/ga/gameconf/package.nix | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/ga/gameconf/package.nix

diff --git a/pkgs/by-name/ga/gameconf/package.nix b/pkgs/by-name/ga/gameconf/package.nix
new file mode 100644
index 000000000000..066a4d850489
--- /dev/null
+++ b/pkgs/by-name/ga/gameconf/package.nix
@@ -0,0 +1,50 @@
+{
+  stdenv,
+  lib,
+  fetchFromCodeberg,
+  zig_0_16,
+  linkFarm,
+  fetchgit,
+}:
+let
+  zig = zig_0_16;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gameconf";
+  version = "1.0.0";
+
+  src = fetchFromCodeberg {
+    owner = "JeppeUseNixos";
+    repo = "gameconf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6K4s1dy9+kcw1SfduCsxYByK7buXa6cVDX/Xu9Dhifs=";
+  };
+
+  nativeBuildInputs = [ zig.hook ];
+
+  zigDeps = zig.fetchDeps {
+    inherit (finalAttrs) src pname version;
+    fetchAll = true;
+    hash = "sha256-Rem8TXZz/UFgqqN8D+3SeTgBc5XFdhTIwpoVy+mJHOQ=";
+  };
+  #zigBuildFlags = [
+  #  "--system"
+  #  "${finalAttrs.zigDeps}"
+  #];
+
+  strictDeps = true;
+  postConfigure = ''
+    ln -s ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://codeberg.org/JeppeUseNixos/gameconf";
+    description = "Tool for configuring steam games";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ jeppe ];
+    platforms = lib.platforms.linux;
+  };
+
+})
