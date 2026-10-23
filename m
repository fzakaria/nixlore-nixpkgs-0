From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql: fix riscv64-linux build
Date: Fri, 23 Oct 2026 10:00:20 +0000
Message-ID: <577739.patch.861f53ec3914@nixpkgs.nixlore.dev>
In-Reply-To: <577739@nixpkgs.nixlore.dev>
References: <577739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577739/commits/861f53ec3914ce7f09d5954715a376d96fa48a46
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/generic.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 8332f4d4e2de..e103b1acda7e 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -64,7 +64,10 @@
   icu,
 
   # JIT
-  jitSupport ? stdenv.hostPlatform.canExecute stdenv.buildPlatform,
+  jitSupport ? (
+    # LLVM JIT crashes the backend on riscv64 (26/230 regress tests fail)
+    stdenv.hostPlatform.canExecute stdenv.buildPlatform && !stdenv.hostPlatform.isRiscV64
+  ),
   llvmPackages,
   nukeReferences,
   overrideCC,
