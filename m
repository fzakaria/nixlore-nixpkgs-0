From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musly: fix build with gcc15
Date: Mon, 04 May 2026 04:26:18 +0000
Message-ID: <516327.patch.7b08c4572f97@nixpkgs.nixlore.dev>
In-Reply-To: <516327@nixpkgs.nixlore.dev>
References: <516327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516327/commits/7b08c4572f97e322d727832ff6b7cf953709d006
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musly/0005-Fix-minilog-get.patch | 13 +++++++++++++
 pkgs/by-name/mu/musly/package.nix                |  4 ++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/by-name/mu/musly/0005-Fix-minilog-get.patch

diff --git a/pkgs/by-name/mu/musly/0005-Fix-minilog-get.patch b/pkgs/by-name/mu/musly/0005-Fix-minilog-get.patch
new file mode 100644
index 000000000000..701124a097fc
--- /dev/null
+++ b/pkgs/by-name/mu/musly/0005-Fix-minilog-get.patch
@@ -0,0 +1,13 @@
+diff --git a/include/minilog.h b/include/minilog.h
+index b1c387e..9390a6e 100644
+--- a/include/minilog.h
++++ b/include/minilog.h
+@@ -198,7 +198,7 @@ Log<T>::from_string(
+     else if (level == "NONE")
+         return logNONE;
+     else {
+-        Log<T>().Get(logWARNING) << "Unknown logging level '" << level
++        Log<T>().get(logWARNING) << "Unknown logging level '" << level
+                 << "'. Using INFO level as default.";
+         return logINFO;
+     }
diff --git a/pkgs/by-name/mu/musly/package.nix b/pkgs/by-name/mu/musly/package.nix
index 07cb806a21f0..cf3ed188ea69 100644
--- a/pkgs/by-name/mu/musly/package.nix
+++ b/pkgs/by-name/mu/musly/package.nix
@@ -37,6 +37,10 @@ stdenv.mkDerivation {
     ./0002-Fix-build-with-C-17.patch
     ./0003-Modernize-CMake-build-system.patch
     ./0004-Use-pkg-config-to-find-libresample-and-kissfft.patch
+    # Fix build with gcc15: minilog.h uses Get() instead of get() in unused
+    # template code
+    # https://github.com/dominikschnitzer/musly/pull/55
+    ./0005-Fix-minilog-get.patch
   ];
 
   nativeBuildInputs = [
