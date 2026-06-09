From: =?utf-8?q?Bruno_Adel=C3=A9?= <brunoadele@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] nixos/facter: fix facter-changes output
Date: Tue, 09 Jun 2026 16:49:50 +0000
Message-ID: <530006.patch.4c3a6ad8dbd4@nixpkgs.nixlore.dev>
In-Reply-To: <530006@nixpkgs.nixlore.dev>
References: <530006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530006/commits/4c3a6ad8dbd4c72fcc8bc15536414f50ed266410
X-GitHub-Login: badele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/facter/facter-changes.py | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/hardware/facter/facter-changes.py b/nixos/modules/hardware/facter/facter-changes.py
index c747548d7502..215f6e31e826 100644
--- a/nixos/modules/hardware/facter/facter-changes.py
+++ b/nixos/modules/hardware/facter/facter-changes.py
@@ -32,9 +32,9 @@ def run_command(args: list[str], *, suppress_stderr: bool = False) -> str:
     result = subprocess.run(
         args,
         check=True,
-        capture_output=True,
-        text=True,
+        stdout=subprocess.PIPE,
         stderr=subprocess.DEVNULL if suppress_stderr else None,
+        text=True,
     )
     return result.stdout.strip()
 
