From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] cmake: setup-hook.sh: accept dontExecuteCMake to populate flags without execution
Date: Wed, 22 Apr 2026 17:33:58 +0000
Message-ID: <512469.patch.0d3ada2481a0@nixpkgs.nixlore.dev>
In-Reply-To: <512469@nixpkgs.nixlore.dev>
References: <512469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512469/commits/0d3ada2481a0412cf33ebc2a66643c6ed4ddae1f
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake/setup-hook.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
index b0dc4a75010c..f62c41391897 100755
--- a/pkgs/by-name/cm/cmake/setup-hook.sh
+++ b/pkgs/by-name/cm/cmake/setup-hook.sh
@@ -489,7 +489,9 @@ cmakeConfigurePhase() {
 
     echoCmd 'cmake flags' "${flagsArray[@]}"
 
-    cmake "$cmakeDir" "${flagsArray[@]}"
+    if [[ -z "${dontExecuteCMake-}" ]]; then
+        cmake "$cmakeDir" "${flagsArray[@]}"
+    fi
 
     if ! [[ -v enableParallelBuilding ]]; then
         enableParallelBuilding=1
