From: "Nikolas Moya" <nikolasmoya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update bgfx hash to avoid 404
Date: Wed, 17 Jun 2026 01:33:31 +0000
Message-ID: <532518.patch.4d063cef577e@nixpkgs.nixlore.dev>
In-Reply-To: <532518@nixpkgs.nixlore.dev>
References: <532518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532518/commits/4d063cef577efaa933762bcf175252d2df5d46eb
X-GitHub-Login: nmoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bgfx-waitable-swapchain-fallback.patch    | 27 +++++++++++++++++++
 pkgs/by-name/vp/vpinball/package.nix          |  7 +++++
 pkgs/by-name/vp/vpinball/sources.nix          |  8 +++---
 3 files changed, 39 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/vp/vpinball/bgfx-waitable-swapchain-fallback.patch

diff --git a/pkgs/by-name/vp/vpinball/bgfx-waitable-swapchain-fallback.patch b/pkgs/by-name/vp/vpinball/bgfx-waitable-swapchain-fallback.patch
new file mode 100644
index 000000000000..a34b058a4400
--- /dev/null
+++ b/pkgs/by-name/vp/vpinball/bgfx-waitable-swapchain-fallback.patch
@@ -0,0 +1,27 @@
+diff --git a/src/renderer/RenderDevice.cpp b/src/renderer/RenderDevice.cpp
+--- a/src/renderer/RenderDevice.cpp
++++ b/src/renderer/RenderDevice.cpp
+@@ -587,9 +587,14 @@
+    uint32_t lastGpuFrameNum = 0;
+    uint64_t avgGPUFrameLength = 0;
+ 
++#ifdef BGFX_CAPS_WAITABLE_SWAPCHAIN
+    const bool waitableSwapchain = (bgfx::getCaps()->supported & BGFX_CAPS_WAITABLE_SWAPCHAIN) != 0;
+    if (waitableSwapchain)
+       bgfx::waitForSwapchain();
++#else
++   // The pinned bgfx predates waitable swapchains; use VPX's existing frame-pacing fallback.
++   const bool waitableSwapchain = false;
++#endif
+ 
+ #if BX_PLATFORM_WINDOWS
+    // Use highest priority for better timing and lower jitter (as we are doing software pacing)
+@@ -802,7 +807,9 @@
+       {
+          BEGIN_SPAN(tagSpan, "WaitSC")
+          g_pplayer->m_renderProfiler->EnterProfileSection(FrameProfiler::PROFILE_RENDER_WAIT_SC);
++#ifdef BGFX_CAPS_WAITABLE_SWAPCHAIN
+          bgfx::waitForSwapchain();
++#endif
+          g_pplayer->m_renderProfiler->ExitProfileSection();
+          // Evaluate latency as the delay between when we submitted the frame data and when the swapchain has an empty slot (as this denotes that the Present operation has been performed)
diff --git a/pkgs/by-name/vp/vpinball/package.nix b/pkgs/by-name/vp/vpinball/package.nix
index f6d9f0be8b16..e4a9e0a9737f 100644
--- a/pkgs/by-name/vp/vpinball/package.nix
+++ b/pkgs/by-name/vp/vpinball/package.nix
@@ -63,6 +63,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-xh8IQknCvZAta3Lv6yuwq7yxsbgOBjRgMduBNGxQdTM=";
   };
 
+  prePatch = ''
+    # The upstream source uses CRLF line endings; normalize only the file being patched.
+    sed -i 's/\r$//' src/renderer/RenderDevice.cpp
+  '';
+
+  patches = [ ./bgfx-waitable-swapchain-fallback.patch ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
diff --git a/pkgs/by-name/vp/vpinball/sources.nix b/pkgs/by-name/vp/vpinball/sources.nix
index 6d4afc7886ca..3dca8976d15d 100644
--- a/pkgs/by-name/vp/vpinball/sources.nix
+++ b/pkgs/by-name/vp/vpinball/sources.nix
@@ -1,7 +1,7 @@
 { fetchFromGitHub, fetchurl }:
 
 {
-  # Versions mirror the sources used by platforms/linux-x64/external.sh.
+  # Versions mirror the sources used by platforms/linux-x64/external.sh, except bgfx.
   sdl = fetchFromGitHub {
     owner = "libsdl-org";
     repo = "SDL";
@@ -35,11 +35,13 @@
     hash = "sha256-t4u6ZuH6soUc8HJr/AMQBHXLJQWOXpfwv6EAvPA2+y4=";
   };
 
+  # The upstream BGFX_PATCH_SHA is no longer available; use a fork revision
+  # compatible with the pinned bgfx.cmake bundle instead.
   bgfx = fetchFromGitHub {
     owner = "vbousquet";
     repo = "bgfx";
-    rev = "66fbca4dfe93da62b0f145bec872ee96df326afa";
-    hash = "sha256-2h7ZBO7rV/ra6fryqxEfrB3k/nWr6yu8wk+hPuKXxMk=";
+    rev = "6ca9bb94a50a154b2a8f06b35595eed7c5e04639";
+    hash = "sha256-a+BZSfiE6IMVP1OH/6DDGze0lFQEQN8VEpU10y+EwFQ=";
   };
 
   pinmame = fetchFromGitHub {
