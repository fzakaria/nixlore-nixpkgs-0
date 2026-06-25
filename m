From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maturinBuildHook: respect dontStrip when calling
Date: Thu, 25 Jun 2026 21:01:36 +0000
Message-ID: <535394.patch.c571599b497c@nixpkgs.nixlore.dev>
In-Reply-To: <535394@nixpkgs.nixlore.dev>
References: <535394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535394/commits/c571599b497c28ffb2188f082e16520aa30e8415
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/hooks/maturin-build-hook.sh | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/hooks/maturin-build-hook.sh b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
index 3f4625a4bc32..28fcd643f93c 100644
--- a/pkgs/build-support/rust/hooks/maturin-build-hook.sh
+++ b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
@@ -22,11 +22,14 @@ maturinBuildHook() {
         "--offline"
         "--target" "@rustcTargetSpec@"
         "--manylinux" "off"
-        "--strip"
         "--out" "$dist"
         "--interpreter" "$interpreter_name"
     )
 
+    if [ -z "${dontStrip-}" ]; then
+      flagsArray+=("--strip")
+    fi
+
     if [ -n "${maturinBuildProfile}" ]; then
       flagsArray+=("--profile" "${maturinBuildProfile}")
     else
