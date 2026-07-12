From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 73/77] acli: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:56 +0000
Message-ID: <541166.patch.91c3cab3e68e@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/91c3cab3e68e485a801b2580b7ce18cc65204e62
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acli/update.py | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ac/acli/update.py b/pkgs/by-name/ac/acli/update.py
index 4afb0b902f6d..0bec673b26b0 100755
--- a/pkgs/by-name/ac/acli/update.py
+++ b/pkgs/by-name/ac/acli/update.py
@@ -10,7 +10,7 @@ from urllib.request import urlopen, Request
 
 def get_arch_os_key(url) -> str:
     if "darwin_amd64" in url:
-        return "x86_64-darwin"
+        return None
     elif "darwin_arm64" in url:
         return "aarch64-darwin"
     elif "linux_amd64" in url:
@@ -57,9 +57,8 @@ def parse_and_check(content):
         )
 
     for url, hex_sha in matches:
-        key = get_arch_os_key(url)
-
-        data["sources"][key] = {"url": url, "sha256": hex_sha}
+        if key := get_arch_os_key(url):
+            data["sources"][key] = {"url": url, "sha256": hex_sha}
 
     data["sources"] = dict(sorted(data["sources"].items()))
 
