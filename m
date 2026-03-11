From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opencl-cts: fix binaries being nested under cmakeBuildType
Date: Wed, 11 Mar 2026 18:37:49 +0000
Message-ID: <498984.patch.b0d9a5a5c81b@nixpkgs.nixlore.dev>
In-Reply-To: <498984@nixpkgs.nixlore.dev>
References: <498984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498984/commits/b0d9a5a5c81bd7b54e5f8f08e1d53bf37422ff6c
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencl-cts/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/opencl-cts/package.nix b/pkgs/by-name/op/opencl-cts/package.nix
index e49e10599024..f60f6f2f683e 100644
--- a/pkgs/by-name/op/opencl-cts/package.nix
+++ b/pkgs/by-name/op/opencl-cts/package.nix
@@ -48,6 +48,11 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "OPENCL_LIBRARIES" "OpenCL")
   ];
 
+  # Upstream installs to bin/$<CONFIG> (e.g. bin/Release/); flatten it.
+  postInstall = ''
+    mv "$out/bin/''${cmakeBuildType:-Release}"/* "$out"/bin/
+  '';
+
   meta = {
     description = "OpenCL Conformance Test Suite";
     homepage = "https://github.com/KhronosGroup/OpenCL-CTS";
