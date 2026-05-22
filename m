From: "Colin Hooper" <chopper2000uk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/foot: fix zsh prompt marker precmd function being overwritten by the end pipe marker precmd function
Date: Fri, 22 May 2026 15:33:18 +0000
Message-ID: <523065.patch.64a6456f520d@nixpkgs.nixlore.dev>
In-Reply-To: <523065@nixpkgs.nixlore.dev>
References: <523065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523065/commits/64a6456f520d39e8439f9a1ef613e9040ec4bb5e
X-GitHub-Login: chopper2000uk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/foot/zshrc | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/programs/foot/zshrc b/nixos/modules/programs/foot/zshrc
index 043db42e2838..186f21c987e5 100644
--- a/nixos/modules/programs/foot/zshrc
+++ b/nixos/modules/programs/foot/zshrc
@@ -9,14 +9,11 @@ function chpwd-osc7-pwd() {
     (( ZSH_SUBSHELL )) || osc7-pwd
 }
 
-precmd() {
-    print -Pn "\e]133;A\e\\"
-}
-
 function precmd {
     if ! builtin zle; then
         print -n "\e]133;D\e\\"
     fi
+    print -Pn "\e]133;A\e\\"
 }
 
 function preexec {
