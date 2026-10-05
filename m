From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/soft-serve: fix startup on fresh state directory
Date: Mon, 05 Oct 2026 20:40:06 +0000
Message-ID: <570619.patch.69f0ee21c2c5@nixpkgs.nixlore.dev>
In-Reply-To: <570619@nixpkgs.nixlore.dev>
References: <570619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570619/commits/69f0ee21c2c581156b18f185cf8bd280cf53f0cf
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/soft-serve.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/soft-serve.nix b/nixos/modules/services/misc/soft-serve.nix
index 63b4fc120638..eea9dd7fdf7e 100644
--- a/nixos/modules/services/misc/soft-serve.nix
+++ b/nixos/modules/services/misc/soft-serve.nix
@@ -62,7 +62,7 @@ in
         ExecStart = "${lib.getExe cfg.package} serve";
 
         # Hooks must be executable, but DynamicUser mounts /var/lib/private as noexec
-        ExecPaths = "${stateDir}/repos";
+        ExecPaths = stateDir;
 
         StateDirectory = "soft-serve";
         WorkingDirectory = stateDir;
