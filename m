From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixosTests.nspawn-interactive: show host display readiness errors
Date: Sat, 24 Oct 2026 22:18:18 +0000
Message-ID: <578540.patch.ab13f89c71ba@nixpkgs.nixlore.dev>
In-Reply-To: <578540@nixpkgs.nixlore.dev>
References: <578540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578540/commits/ab13f89c71ba693a7040f73f7cd16611d4e4b3d9
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nixos-test-driver/nspawn-interactive.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/nixos-test-driver/nspawn-interactive.nix b/nixos/tests/nixos-test-driver/nspawn-interactive.nix
index 2d412e8ee18b..000009bfca35 100644
--- a/nixos/tests/nixos-test-driver/nspawn-interactive.nix
+++ b/nixos/tests/nixos-test-driver/nspawn-interactive.nix
@@ -40,7 +40,7 @@ in
         def can_connect(_last_try: bool) -> bool:
             return subprocess.call(
                 ["${lib.getExe hostPkgs.xdotool}", "getdisplaygeometry"],
-                stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
+                stdout=subprocess.DEVNULL,
             ) == 0
 
         retry(can_connect, timeout=dt.timedelta(seconds=30))
