From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maturinBuildHook: respect dontStrip when calling
Date: Sun, 12 Jul 2026 22:11:06 +0000
Message-ID: <541224.patch.08419972957b@nixpkgs.nixlore.dev>
In-Reply-To: <541224@nixpkgs.nixlore.dev>
References: <541224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541224/commits/08419972957b33d3f05e35777549093b65b2c06f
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
