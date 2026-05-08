From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] lib.modules: avoid merging when type is already specified
Date: Fri, 08 May 2026 01:08:29 +0000
Message-ID: <517881.patch.89a82e0ec77d@nixpkgs.nixlore.dev>
In-Reply-To: <517881@nixpkgs.nixlore.dev>
References: <517881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517881/commits/89a82e0ec77dea3db803ef35248660c85b16a24e
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index aade6cd7b454..32012302c631 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1508,7 +1508,7 @@ let
   fixupOptionType =
     loc: opt:
     if opt.type.getSubModules or null == null then
-      opt // { type = opt.type or types.unspecified; }
+      if opt ? type then opt else opt // { type = types.unspecified; }
     else
       opt
       // {
