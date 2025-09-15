From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa.llvmpipeHook: do not set LIBGL_DRIVERS_PATH
Date: Mon, 15 Sep 2025 23:29:38 +0000
Message-ID: <443285.patch.31294dc1d82d@nixpkgs.nixlore.dev>
In-Reply-To: <443285@nixpkgs.nixlore.dev>
References: <443285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443285/commits/31294dc1d82dafd9a9a29bab780cbf2cbaf53720
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Mesa 24.2, LIBGL_DRIVERS_PATH has been dropped in favor of
making all the GL frontends link directly to the Gallium backend driver.
---
 pkgs/development/libraries/mesa/llvmpipe-hook.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/mesa/llvmpipe-hook.sh b/pkgs/development/libraries/mesa/llvmpipe-hook.sh
index b5d2c034eb09..c7156861a65b 100644
--- a/pkgs/development/libraries/mesa/llvmpipe-hook.sh
+++ b/pkgs/development/libraries/mesa/llvmpipe-hook.sh
@@ -3,7 +3,6 @@
 # Mesa: force software rendering
 # https://docs.mesa3d.org/envvars.html
 export LIBGL_ALWAYS_SOFTWARE=true
-export LIBGL_DRIVERS_PATH=@mesa@/lib/dri
 
 # GLX
 # glvnd just does dlopen("libGLX_%s.so"), so we have to resort to
