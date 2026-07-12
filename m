From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/77] floorp-bin-unwrapped: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:22 +0000
Message-ID: <541166.patch.cc249b5e2209@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/cc249b5e2209e4bd669aa38473f0474d3ae2f0c2
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/floorp-bin-unwrapped/update.sh | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/floorp-bin-unwrapped/update.sh b/pkgs/by-name/fl/floorp-bin-unwrapped/update.sh
index 3d0b87d688f2..f912437dd84b 100755
--- a/pkgs/by-name/fl/floorp-bin-unwrapped/update.sh
+++ b/pkgs/by-name/fl/floorp-bin-unwrapped/update.sh
@@ -34,10 +34,9 @@ jq '
           elif .url | contains("linux-x86_64") then
             {key: "x86_64-linux", value: .}
           elif .url | contains("macOS-universal") then
-            [{key: "aarch64-darwin", value: .}, {key: "x86_64-darwin", value: .}]
+            {key: "aarch64-darwin", value: .}
           else null end
         )
-      | flatten
       | from_entries
     )
   }
