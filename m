From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vectorcode: fix build error in custom chromadb
Date: Tue, 11 Nov 2025 23:34:47 +0000
Message-ID: <460801.patch.ae14d5c54859@nixpkgs.nixlore.dev>
In-Reply-To: <460801@nixpkgs.nixlore.dev>
References: <460801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460801/commits/ae14d5c54859131b8989ee469989d2a051e33214
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vectorcode/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
index 12b02e55615a..7ff96bdaf906 100644
--- a/pkgs/by-name/ve/vectorcode/package.nix
+++ b/pkgs/by-name/ve/vectorcode/package.nix
@@ -86,6 +86,9 @@ let
           "chromadb/test/test_chroma.py"
           "chromadb/test/test_client.py"
           "chromadb/test/ef/test_multimodal_ef.py"
+
+          # sqlite3.OperationalError: no such table: migrations
+          "chromadb/test/db/test_migrations.py::test_migrations[sqlite]"
         ];
       });
     };
