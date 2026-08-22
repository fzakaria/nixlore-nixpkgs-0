From: "Tim Schubert" <dadada@dadada.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/soft-serve: fix missing state directory
Date: Sat, 22 Aug 2026 15:22:44 +0000
Message-ID: <555424.patch.a2f3d3d476b7@nixpkgs.nixlore.dev>
In-Reply-To: <555424@nixpkgs.nixlore.dev>
References: <555424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555424/commits/a2f3d3d476b7315a8e33bdbd60c7a6077f9705f7
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/soft-serve.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/soft-serve.nix b/nixos/modules/services/misc/soft-serve.nix
index 63b4fc120638..fe63d92443f1 100644
--- a/nixos/modules/services/misc/soft-serve.nix
+++ b/nixos/modules/services/misc/soft-serve.nix
@@ -64,7 +64,7 @@ in
         # Hooks must be executable, but DynamicUser mounts /var/lib/private as noexec
         ExecPaths = "${stateDir}/repos";
 
-        StateDirectory = "soft-serve";
+        StateDirectory = "soft-serve soft-serve/repos";
         WorkingDirectory = stateDir;
         ProcSubset = "pid";
         ProtectProc = "invisible";
