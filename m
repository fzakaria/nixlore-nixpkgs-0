From: "Alexander Sergeev" <etc9053@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] drogon: fix build with libc++
Date: Mon, 16 Nov 2026 08:24:41 +0000
Message-ID: <588927.patch.90252783d817@nixpkgs.nixlore.dev>
In-Reply-To: <588927@nixpkgs.nixlore.dev>
References: <588927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588927/commits/90252783d817e857fbefdfea9b309be5da9d2637
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Explicitly discard the nodiscard result of Trantor's future::get() so the package builds with libc++.

Assisted-by: GitHub Copilot (gpt-6-luna)

Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
---
 pkgs/by-name/dr/drogon/ignore-nodiscard-result.patch | 11 +++++++++++
 pkgs/by-name/dr/drogon/package.nix                   |  1 +
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/by-name/dr/drogon/ignore-nodiscard-result.patch

diff --git a/pkgs/by-name/dr/drogon/ignore-nodiscard-result.patch b/pkgs/by-name/dr/drogon/ignore-nodiscard-result.patch
new file mode 100644
index 000000000000..9eb37318cc67
--- /dev/null
+++ b/pkgs/by-name/dr/drogon/ignore-nodiscard-result.patch
@@ -0,0 +1,11 @@
+diff --git a/trantor/trantor/utils/TaskQueue.h b/trantor/trantor/utils/TaskQueue.h
+--- a/trantor/trantor/utils/TaskQueue.h
++++ b/trantor/trantor/utils/TaskQueue.h
+@@ -49,7 +49,7 @@
+             prom.set_value(1);
+         });
+-        fut.get();
++        (void)fut.get();
+     };
+     virtual ~TaskQueue()
+     {
diff --git a/pkgs/by-name/dr/drogon/package.nix b/pkgs/by-name/dr/drogon/package.nix
index bda690733252..398eb55a86c7 100644
--- a/pkgs/by-name/dr/drogon/package.nix
+++ b/pkgs/by-name/dr/drogon/package.nix
@@ -62,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     # this part of the test would normally fail because it attempts to configure a CMake project that uses find_package on itself
     # this patch makes drogon and trantor visible to the test
     ./fix_find_package.patch
+    ./ignore-nodiscard-result.patch
   ];
 
   # modifying PATH here makes drogon_ctl visible to the test
