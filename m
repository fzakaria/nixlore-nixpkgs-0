From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ratty: add x11 dependencies
Date: Thu, 29 Oct 2026 13:25:33 +0000
Message-ID: <580505.patch.224358c2fa52@nixpkgs.nixlore.dev>
In-Reply-To: <580505@nixpkgs.nixlore.dev>
References: <580505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580505/commits/224358c2fa5204c4308acbf319395600b2befe19
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ratty/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ra/ratty/package.nix b/pkgs/by-name/ra/ratty/package.nix
index 0eba2c9ac846..3b9748647829 100644
--- a/pkgs/by-name/ra/ratty/package.nix
+++ b/pkgs/by-name/ra/ratty/package.nix
@@ -2,8 +2,12 @@
   fetchFromGitHub,
   fontconfig,
   lib,
+  libx11,
   libxcb,
+  libxcursor,
+  libxi,
   libxkbcommon,
+  libxrandr,
   makeBinaryWrapper,
   pkg-config,
   rustPlatform,
@@ -48,7 +52,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wrapProgram $out/bin/ratty \
       --set LD_LIBRARY_PATH "${
         lib.makeLibraryPath [
+          libx11
+          libxcursor
+          libxi
           libxkbcommon
+          libxrandr
           vulkan-loader
           wayland
         ]
