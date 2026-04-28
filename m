From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lib.systems.parse: only check condition once
Date: Tue, 28 Apr 2026 18:13:08 +0000
Message-ID: <514493.patch.7fcbff801da7@nixpkgs.nixlore.dev>
In-Reply-To: <514493@nixpkgs.nixlore.dev>
References: <514493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514493/commits/7fcbff801da7e94701efd93369f090e025ee85dd
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/parse.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 0e3a6c2a1239..3f636442ee9d 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -418,10 +418,8 @@ rec {
   gnuNetBSDDefaultExecFormat =
     cpu:
     if
-      (cpu.family == "arm" && cpu.bits == 32)
-      || (cpu.family == "sparc" && cpu.bits == 32)
-      || (cpu.family == "m68k" && cpu.bits == 32)
-      || (cpu.family == "x86" && cpu.bits == 32)
+      cpu.bits == 32
+      && (cpu.family == "arm" || cpu.family == "sparc" || cpu.family == "m68k" || cpu.family == "x86")
     then
       execFormats.aout
     else
