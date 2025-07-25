From: "Niols" <niols@niols.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib.fileset: expose the `empty` fileset
Date: Fri, 25 Jul 2025 11:41:29 +0000
Message-ID: <428293.patch.b99df9d49420@nixpkgs.nixlore.dev>
In-Reply-To: <428293@nixpkgs.nixlore.dev>
References: <428293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428293/commits/b99df9d49420998abd4fb72d666ec1835dec10e4
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fileset/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
index 27a4d80f68ad..32bc00a227b3 100644
--- a/lib/fileset/default.nix
+++ b/lib/fileset/default.nix
@@ -1007,6 +1007,17 @@ in
           submodules = recurseSubmodules;
         };
 
+  /**
+    The empty fileset. It can be useful as a default value or as starting accumulator for a folding operation.
+
+    # Type
+
+    ```
+    empty :: FileSet
+    ```
+  */
+  empty = _emptyWithoutBase;
+
   /**
     Tests whether a given value is a fileset, or can be used in place of a fileset.
 
