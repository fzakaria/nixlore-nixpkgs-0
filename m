From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] victoriatraces: 0.5.1 -> 0.6.0
Date: Sun, 11 Jan 2026 10:36:19 +0000
Message-ID: <478981.patch.40e5aeb9c8f1@nixpkgs.nixlore.dev>
In-Reply-To: <478981@nixpkgs.nixlore.dev>
References: <478981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478981/commits/40e5aeb9c8f1c31652bc45a21f1b57999b341d6a
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://docs.victoriametrics.com/victoriatraces/changelog/#v060

Just like victoriametrics[1], we now need to allow `mincore`:

    SECCOMP auid=4294967295 uid=61888 gid=61888 ses=4294967295 pid=859923 comm="victoria-traces" exe="/nix/store/kxqhlmqdc6ml4l9asb69w39yny88hmvf-VictoriaTraces-0.6.0/bin/victoria-traces" sig=31 arch=c000003e syscall=27 compat=0 ip=0x40578e code=0x80000000

[1] efca7ca9dc82b268c6773189a1fee25b6b6ed670
---
 nixos/modules/services/databases/victoriatraces.nix |  1 +
 pkgs/by-name/vi/victoriatraces/package.nix          | 11 ++---------
 2 files changed, 3 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/databases/victoriatraces.nix b/nixos/modules/services/databases/victoriatraces.nix
index a15662f9d060..ffec21732f9d 100644
--- a/nixos/modules/services/databases/victoriatraces.nix
+++ b/nixos/modules/services/databases/victoriatraces.nix
@@ -156,6 +156,7 @@ in
         SystemCallFilter = [
           "@system-service"
           "~@privileged"
+          "mincore"
         ];
       };
 
diff --git a/pkgs/by-name/vi/victoriatraces/package.nix b/pkgs/by-name/vi/victoriatraces/package.nix
index 6727f513a08f..4c7657e43286 100644
--- a/pkgs/by-name/vi/victoriatraces/package.nix
+++ b/pkgs/by-name/vi/victoriatraces/package.nix
@@ -13,22 +13,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "VictoriaTraces";
-  version = "0.5.1";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "VictoriaMetrics";
     repo = "VictoriaTraces";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RvP3hLM8SoDN91PATTI5RTKwnJsomBtWIakRlBprEPA=";
+    hash = "sha256-gXdOPRC3oxMAimMc4v0CjTb224qiocFY9/1PFH4hbRw=";
   };
 
-  postPatch = ''
-    substituteInPlace go.mod \
-      --replace-fail "go 1.25.4" "go 1.25.3"
-    substituteInPlace vendor/modules.txt \
-      --replace-fail "go 1.25.4" "go 1.25.3"
-  '';
-
   vendorHash = null;
 
   subPackages =
