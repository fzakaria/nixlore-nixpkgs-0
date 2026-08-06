From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] lib.fileset: compare to baseString directly
Date: Thu, 06 Aug 2026 13:53:12 +0000
Message-ID: <549885.patch.3b58c2719e42@nixpkgs.nixlore.dev>
In-Reply-To: <549885@nixpkgs.nixlore.dev>
References: <549885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549885/commits/3b58c2719e4228f15d084ef7cd83fe25f18d872d
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stringLength check is equivalent at this point, but having to
actualy create the thunk for calling stringLength is likely slower than
just letting Nix handle the equality check.
---
 lib/fileset/internal.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
index ff073904a87b..704fd10835da 100644
--- a/lib/fileset/internal.nix
+++ b/lib/fileset/internal.nix
@@ -587,7 +587,7 @@ rec {
           # With base /foo/bar this matches /foo/bar and /foo/bar/baz
           # hasPrefix "/foo/bar/" "/foo/bar/baz/"
           if getBaseStringPrefix pathSlash == baseString then
-            if stringLength pathSlash == baseLength then
+            if pathSlash == baseString then
               # The path is the base directory itself, which is always included
               true
             else
