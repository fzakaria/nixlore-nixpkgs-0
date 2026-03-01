From: "sauricat" <linshu1729@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pebl: init at 2.3.0
Date: Sun, 01 Mar 2026 02:25:46 +0000
Message-ID: <495398.patch.51bcbae0bfc3@nixpkgs.nixlore.dev>
In-Reply-To: <495398@nixpkgs.nixlore.dev>
References: <495398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495398/commits/51bcbae0bfc3813ba61b01c54107de3d6d0eabc3
X-GitHub-Login: sauricat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pebl/package.nix | 53 ++++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/pe/pebl/package.nix

diff --git a/pkgs/by-name/pe/pebl/package.nix b/pkgs/by-name/pe/pebl/package.nix
new file mode 100644
index 000000000000..1078c8b429d8
--- /dev/null
+++ b/pkgs/by-name/pe/pebl/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  clangStdenv,
+  fetchFromGitHub,
+  SDL2,
+  SDL2_ttf,
+  SDL2_image,
+  SDL2_mixer,
+  SDL2_net,
+  SDL2_gfx,
+  curl,
+  libpng,
+}:
+
+clangStdenv.mkDerivation rec {
+  pname = "pebl";
+  version = "2.3.0";
+  src = fetchFromGitHub {
+    owner = "stmueller";
+    repo = pname;
+    rev = version;
+    hash = "sha256-5BJUY4HHcWSzkPEuZRY9eguLJT5OTVMMqzzcnB9XSts=";
+  };
+  buildInputs = [
+    SDL2
+    SDL2_ttf
+    SDL2_image
+    SDL2_mixer
+    SDL2_net
+    SDL2_gfx
+    curl
+    libpng
+  ];
+  env.NIX_CFLAGS_COMPILE = ''
+    -I${SDL2.dev}/include/SDL2
+    -I${SDL2_ttf}/include/SDL2
+    -I${SDL2_image}/include/SDL2
+    -I${SDL2_mixer.dev}/include/SDL2
+    -I${SDL2_net.dev}/include/SDL2
+    -I${SDL2_gfx.dev}/include/SDL2
+    -I${curl.dev}/include
+  '';
+
+  installFlags = [ "PREFIX=${placeholder "out"}/" ];
+
+  meta = {
+    description = "Psychology Experiment Building Language";
+    license = lib.licenses.gpl2;
+    mainProgram = "pebl2";
+    maintainers = with lib.maintainers; [ sauricat ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
