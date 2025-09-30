From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/48] lib/types: fix setType
Date: Tue, 30 Sep 2025 17:02:59 +0000
Message-ID: <447536.patch.ccd2cdc1292d@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/ccd2cdc1292dcf077bd93d203064b860ebdfceb1
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 777ba457c2ec..622a6a3eabd7 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -112,10 +112,12 @@ let
 
     setType =
       typeName: value:
-      value
-      // {
-        _type = typeName;
-      };
+      let
+        ext = {
+          _type = typeName;
+        };
+      in
+      if value ? extend then value.extend (final: prev: ext) else value // ext;
 
     # Default type merging function
     # takes two type functors and return the merged type
