From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strobealign: fix build with gcc 15
Date: Fri, 08 May 2026 08:02:03 +0000
Message-ID: <517973.patch.6402fc286fbc@nixpkgs.nixlore.dev>
In-Reply-To: <517973@nixpkgs.nixlore.dev>
References: <517973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517973/commits/6402fc286fbc8b71ae067bb8b07cf1e8a94c7c22
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/strobealign/include-cstdint.patch | 12 ++++++++++++
 pkgs/by-name/st/strobealign/package.nix           |  4 ++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/st/strobealign/include-cstdint.patch

diff --git a/pkgs/by-name/st/strobealign/include-cstdint.patch b/pkgs/by-name/st/strobealign/include-cstdint.patch
new file mode 100644
index 000000000000..6b0536d588d4
--- /dev/null
+++ b/pkgs/by-name/st/strobealign/include-cstdint.patch
@@ -0,0 +1,12 @@
+diff --git a/ext/robin_hood.h b/ext/robin_hood.h
+index a8f3a78..1c1b1d8 100644
+--- a/ext/robin_hood.h
++++ b/ext/robin_hood.h
+@@ -41,6 +41,7 @@
+
+ #include <algorithm>
+ #include <cstdlib>
++#include <cstdint>
+ #include <cstring>
+ #include <functional>
+ #include <memory> // only to support hash of smart pointers
diff --git a/pkgs/by-name/st/strobealign/package.nix b/pkgs/by-name/st/strobealign/package.nix
index 54f6e6ab866b..891544b36c54 100644
--- a/pkgs/by-name/st/strobealign/package.nix
+++ b/pkgs/by-name/st/strobealign/package.nix
@@ -18,6 +18,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ah21ptyfZbgdJrtCCftYhGh1hfcJ9JpXNsXUp8pZDJw=";
   };
 
+  patches = [
+    ./include-cstdint.patch
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
