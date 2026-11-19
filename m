From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs: rewrite import unit references in one pass
Date: Thu, 19 Nov 2026 20:56:09 +0000
Message-ID: <590595.patch.b1c22cbe00ff@nixpkgs.nixlore.dev>
In-Reply-To: <590595@nixpkgs.nixlore.dev>
References: <590595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590595/commits/b1c22cbe00ff4a020cefbe948952cbfd5af69bd7
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/os-specific/linux/zfs/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
index e2b064493a44..94f0056a1b75 100644
--- a/pkgs/os-specific/linux/zfs/generic.nix
+++ b/pkgs/os-specific/linux/zfs/generic.nix
@@ -289,8 +289,8 @@ let
              if [ -L $i ]; then
                continue
              fi
-             sed -i '/zfs-import-scan.service/d' $i
-             substituteInPlace $i --replace-warn "zfs-import-cache.service" "zfs-import.target"
+             sed -i -e '/zfs-import-scan[.]service/d' \
+               -e 's/zfs-import-cache[.]service/zfs-import.target/g' "$i"
           done
 
           # Remove tests because they add a runtime dependency on gcc
