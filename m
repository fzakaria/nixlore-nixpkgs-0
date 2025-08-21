From: "name_snrl" <Demogorgon-74@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgs-lib/hocon: separate includes from the following fields
Date: Thu, 21 Aug 2025 08:39:38 +0000
Message-ID: <435516.patch.26ed5ef2df0d@nixpkgs.nixlore.dev>
In-Reply-To: <435516@nixpkgs.nixlore.dev>
References: <435516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435516/commits/26ed5ef2df0dae246e86929c595f8994ef925778
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats/hocon/src/src/main.rs            | 10 ++++++++--
 .../formats/hocon/test/comprehensive/expected.txt      |  1 +
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/pkgs-lib/formats/hocon/src/src/main.rs b/pkgs/pkgs-lib/formats/hocon/src/src/main.rs
index 6809ed739159..f01123f07cab 100644
--- a/pkgs/pkgs-lib/formats/hocon/src/src/main.rs
+++ b/pkgs/pkgs-lib/formats/hocon/src/src/main.rs
@@ -210,10 +210,16 @@ impl ToString for HOCONValue {
                 let content = (if includes.is_empty() {
                     items
                 } else {
-                    format!("{}{}", includes, items)
+                    format!("{}\n{}", includes, items)
                 })
                 .split('\n')
-                .map(|s| format!("  {}", s))
+                .map(|s| {
+                    if s.is_empty() {
+                        "".to_string()
+                    } else {
+                        format!("  {}", s)
+                    }
+                })
                 .collect::<Vec<String>>()
                 .join("\n");
 
diff --git a/pkgs/pkgs-lib/formats/hocon/test/comprehensive/expected.txt b/pkgs/pkgs-lib/formats/hocon/test/comprehensive/expected.txt
index ec196be4f686..a9c477ea006c 100644
--- a/pkgs/pkgs-lib/formats/hocon/test/comprehensive/expected.txt
+++ b/pkgs/pkgs-lib/formats/hocon/test/comprehensive/expected.txt
@@ -42,6 +42,7 @@
     include required(file("/nix/store/ccnzr53dpipdacxgci3ii3bqacvb5hxm-hocon-test-include.conf"))
     include "/nix/store/ccnzr53dpipdacxgci3ii3bqacvb5hxm-hocon-test-include.conf"
     include url("https://example.com")
+
   }
 }
 
