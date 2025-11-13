From: "Martin Seller" <martin.n.seller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sdl3-shadercross: init at 0-unstable-2025-09-18
Date: Thu, 13 Nov 2025 06:39:36 +0000
Message-ID: <461163.patch.6095f1ebd404@nixpkgs.nixlore.dev>
In-Reply-To: <461163@nixpkgs.nixlore.dev>
References: <461163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461163/commits/6095f1ebd404b54670b0b588042090e740f32628
X-GitHub-Login: Nyxonios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl3-shadercross/package.nix | 79 ++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/sd/sdl3-shadercross/package.nix

diff --git a/pkgs/by-name/sd/sdl3-shadercross/package.nix b/pkgs/by-name/sd/sdl3-shadercross/package.nix
new file mode 100644
index 000000000000..a6ed11ea2c1b
--- /dev/null
+++ b/pkgs/by-name/sd/sdl3-shadercross/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  sdl3,
+  spirv-cross,
+  directx-shader-compiler,
+  nix-update-script,
+  runCommand,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sdl3-shadercross";
+  version = "0-unstable-2025-09-18";
+
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "libsdl-org";
+    repo = "SDL_shadercross";
+    rev = "3e572c3219ea438bff849cebea34f3aad7e1859b";
+    hash = "sha256-2kpW4AN5eYPY3GxxDpH++nVHtBhSVv5FM2X4I+F2iAU=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    sdl3
+    spirv-cross
+    directx-shader-compiler
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "SDLSHADERCROSS_INSTALL" true)
+    (lib.cmakeBool "SDLSHADERCROSS_TESTS" finalAttrs.finalPackage.doCheck)
+  ];
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  passthru.tests.example = runCommand "compile-spv-example" { } ''
+    cat > example.vert.hlsl << EOF
+    struct Input
+    {
+        float4 position : POSITION;
+        float3 color : COLOR;
+    };
+    float3 main(in Input IN) : COLOR
+    {
+        return IN.color;
+    };
+    EOF
+    ${lib.getExe finalAttrs.finalPackage} example.vert.hlsl -o example.spv
+    touch $out
+  '';
+
+  meta = {
+    description = "Shader translation library";
+    mainProgram = "shadercross";
+    homepage = "https://github.com/libsdl-org/SDL_shadercross";
+    license = lib.licenses.zlib;
+    maintainers = with lib.maintainers; [ nyxonios ];
+    teams = [ lib.teams.sdl ];
+    platforms = lib.platforms.linux;
+  };
+})
