From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mojoshader: init at 0-unstable-2026-02-10
Date: Fri, 20 Mar 2026 18:16:16 +0000
Message-ID: <501695.patch.148a5ecf9de7@nixpkgs.nixlore.dev>
In-Reply-To: <501695@nixpkgs.nixlore.dev>
References: <501695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501695/commits/148a5ecf9de7380ce8c6b38932eb7bc98f9ca1eb
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mojoshader/package.nix | 80 ++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/mo/mojoshader/package.nix

diff --git a/pkgs/by-name/mo/mojoshader/package.nix b/pkgs/by-name/mo/mojoshader/package.nix
new file mode 100644
index 000000000000..ecf3dd311254
--- /dev/null
+++ b/pkgs/by-name/mo/mojoshader/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  writeScript,
+  writeShellScriptBin,
+  cmake,
+  SDL2,
+  dxvk_2,
+}:
+
+let
+  fakeGit = writeShellScriptBin "git" ''
+    if [[ "$1" = "rev-parse" ]]; then
+      echo $out
+    elif [[ "$1" = "rev-list" ]]; then
+      cat $src/.gitrev
+    else
+      echo "fakeGit: unexpected git command: $@" >&2
+      exit 1
+    fi
+  '';
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mojoshader";
+  version = "0-unstable-2026-02-10";
+
+  src = fetchFromGitHub {
+    owner = "icculus";
+    repo = "mojoshader";
+    rev = "abdc80360c1d4560ab8f356035dcd53ae6e9b87f";
+    postCheckout = "git -C $out rev-parse HEAD > $out/.gitrev";
+    hash = "sha256-NWXJfi12zLDDg8jvC+G/Dxf2CZPWtSjYFSo/6EV6qxY=";
+  };
+
+  buildInputs = [ SDL2 ];
+
+  nativeBuildInputs = [
+    cmake
+    fakeGit # https://github.com/icculus/mojoshader/blob/abdc80360c1d4560ab8f356035dcd53ae6e9b87f/CMakeLists.txt#L41-L68
+  ];
+
+  NIX_CFLAGS_COMPILE = lib.optionalString (!stdenv.hostPlatform.isDarwin) "-I${dxvk_2}/include/dxvk";
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "FLIP_VIEWPORT" true)
+    (lib.cmakeBool "DEPTH_CLIPPING" true)
+    (lib.cmakeBool "XNA4_VERTEXTEXTURE" true)
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    install -Dm644 libmojoshader.* -t $out/lib
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = writeScript "update.sh" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p curl jq common-updater-scripts
+
+    set -euo pipefail
+
+    response=$(curl ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL "https://api.github.com/repos/${finalAttrs.src.owner}/${finalAttrs.src.repo}/commits?per_page=1")
+    rev=$(echo "$response" | jq -r '.[0].sha')
+    date=$(echo "$response" | jq -r '.[0].commit.committer.date' | cut -c1-10)
+    update-source-version mojoshader 0-unstable-$date --rev=$rev
+  '';
+
+  meta = {
+    description = "Library to work with Direct3D shaders on alternate 3D APIs and non-Windows platforms";
+    homepage = "https://icculus.org/mojoshader";
+    license = lib.licenses.zlib;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    platforms = lib.platforms.unix;
+  };
+})
