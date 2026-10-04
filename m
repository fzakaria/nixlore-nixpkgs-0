From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia-optical-flow-sdk: modernize
Date: Sun, 04 Oct 2026 16:01:35 +0000
Message-ID: <570209.patch.e7610283d95f@nixpkgs.nixlore.dev>
In-Reply-To: <570209@nixpkgs.nixlore.dev>
References: <570209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570209/commits/e7610283d95f0c9dfd7a81bd9a063fe5e2e767ac
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/nv/nvidia-optical-flow-sdk/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nv/nvidia-optical-flow-sdk/package.nix b/pkgs/by-name/nv/nvidia-optical-flow-sdk/package.nix
index b347142c62a5..18ca469cee41 100644
--- a/pkgs/by-name/nv/nvidia-optical-flow-sdk/package.nix
+++ b/pkgs/by-name/nv/nvidia-optical-flow-sdk/package.nix
@@ -9,18 +9,25 @@ stdenv.mkDerivation {
   pname = "nvidia-optical-flow-sdk";
   version = "2.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "NVIDIAOpticalFlowSDK";
     rev = "edb50da3cf849840d680249aa6dbef248ebce2ca";
-    sha256 = "0hv0m0k9wl2wjhhl886j7ymngnf2xz7851nfh57s1gy5bv9lgdgz";
+    hash = "sha256-/7VH017Fv6BPgc6Ggs7vwtlnqz/SIEQhlFxQniaoYEM=";
   };
 
   # # We only need the header files. The library files are
   # # in the nvidia_x11 driver.
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/include
     cp -R * $out/include
+
+    runHook postInstall
   '';
 
   # Makes setupCudaHook propagate nvidia-optical-flow-sdk together with cuda
