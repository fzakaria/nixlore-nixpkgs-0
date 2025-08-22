From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] electron: fix update script (#434548)
Date: Fri, 22 Aug 2025 22:44:13 +0000
Message-ID: <436007.patch.a04bd81e706a@nixpkgs.nixlore.dev>
In-Reply-To: <436007@nixpkgs.nixlore.dev>
References: <436007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436007/commits/a04bd81e706addca7ed3711f5910922852203291
X-GitHub-Login: LegusX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/electron/update.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/electron/update.py b/pkgs/development/tools/electron/update.py
index 6baf1135a796..94ba8eca4fa7 100755
--- a/pkgs/development/tools/electron/update.py
+++ b/pkgs/development/tools/electron/update.py
@@ -100,7 +100,7 @@ def get_chromium_gn_source(chromium_tag: str) -> dict:
         .split(")]}'\n")[1]
     )
 
-    gn_commit_date = datetime.strptime(gn_commit_info["commiter"]["time"], "%a %b %d %H:%M:%S %Y %z")
+    gn_commit_date = datetime.strptime(gn_commit_info["committer"]["time"], "%a %b %d %H:%M:%S %Y %z")
     gn_date = gn_commit_date.astimezone(UTC).date().isoformat()
     gn_version = f"0-unstable-{gn_date}"
 
