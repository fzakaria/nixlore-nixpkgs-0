From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] felix86: enable fixBinary
Date: Fri, 03 Apr 2026 10:29:57 +0000
Message-ID: <506264.patch.5df8929b3717@nixpkgs.nixlore.dev>
In-Reply-To: <506264@nixpkgs.nixlore.dev>
References: <506264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506264/commits/5df8929b37171cc451e6fb9f1a000a887d60ebcb
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/felix86.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/felix86.nix b/nixos/modules/programs/felix86.nix
index 0840c528d630..ffdc1d7a0956 100644
--- a/nixos/modules/programs/felix86.nix
+++ b/nixos/modules/programs/felix86.nix
@@ -53,7 +53,8 @@ in
           # https://www.kernel.org/doc/html/latest/admin-guide/binfmt-misc.html
           openBinary = true;
           matchCredentials = true;
-          fixBinary = false; # cannot have fixBinary when the interpreter is invoked through a shell
+          fixBinary = true;
+          wrapInterpreterInShell = false;
         };
       in
       lib.mkIf (!cfg.disableBinfmt) {
