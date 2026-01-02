From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] cygwin-dll-link: skip non-executable files
Date: Fri, 02 Jan 2026 17:03:22 +0000
Message-ID: <476301.patch.ae16ae18f5f6@nixpkgs.nixlore.dev>
In-Reply-To: <476301@nixpkgs.nixlore.dev>
References: <476301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476301/commits/ae16ae18f5f6faee70de642adf10ea2cf59efe40
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh b/pkgs/os-specific/cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh
index 2d2023d49a71..49cbde49174c 100644
--- a/pkgs/os-specific/cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh
+++ b/pkgs/os-specific/cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh
@@ -25,6 +25,7 @@ _dllDeps() {
 
 _linkDeps() {
   local target="$1" dir="$2" check="$3"
+  [[ ! -x "$target" ]] && echo "_linkDeps: $target is not executable, skipping." 1>&2 && return
   echo 'target:' "$target"
   local dll
   _dllDeps "$target" | while read -r dll; do
