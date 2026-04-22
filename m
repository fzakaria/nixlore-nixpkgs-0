From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] switch-to-configuration-ng: rustfmt
Date: Wed, 22 Apr 2026 23:06:55 +0000
Message-ID: <512578.patch.bb97db3918f6@nixpkgs.nixlore.dev>
In-Reply-To: <512578@nixpkgs.nixlore.dev>
References: <512578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512578/commits/bb97db3918f6313f1bfda4c22c4ba8c1754230b8
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sw/switch-to-configuration-ng/src/main.rs | 25 ++++++++-----------
 1 file changed, 10 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
index aa0d6e6b6012..348f7cae5d65 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
@@ -604,8 +604,10 @@ fn compare_units(current_unit: &UnitInfo, new_unit: &UnitInfo) -> UnitComparison
                         return UnitComparison::UnequalNeedsRestart;
                     }
                 }
-            } else if section_name == "Exec" && ini_cmp.len() == 1
-                && ini_cmp.contains_key("ExecReload") {
+            } else if section_name == "Exec"
+                && ini_cmp.len() == 1
+                && ini_cmp.contains_key("ExecReload")
+            {
                 ret = UnitComparison::UnequalNeedsReload;
                 continue;
             } else {
@@ -616,7 +618,9 @@ fn compare_units(current_unit: &UnitInfo, new_unit: &UnitInfo) -> UnitComparison
 
     // A section was introduced that was missing in the previous unit
     if !section_cmp.is_empty() {
-        if section_cmp.keys().len() == 1 && (section_cmp.contains_key("Unit") || section_cmp.contains_key("Service")) {
+        if section_cmp.keys().len() == 1
+            && (section_cmp.contains_key("Unit") || section_cmp.contains_key("Service"))
+        {
             if let Some(new_unit_unit) = new_unit.get("Unit") {
                 for ini_key in new_unit_unit.keys() {
                     if !unit_section_ignores.contains_key(ini_key.as_str()) {
@@ -2646,10 +2650,7 @@ invalid
                     &HashMap::from([]),
                     &HashMap::from([(
                         "Service".to_string(),
-                        HashMap::from([(
-                            "ExecReload".to_string(),
-                            vec!["foobar".to_string()]
-                        )])
+                        HashMap::from([("ExecReload".to_string(), vec!["foobar".to_string()])])
                     )])
                 ) == super::UnitComparison::UnequalNeedsReload
             );
@@ -2658,17 +2659,11 @@ invalid
                 super::compare_units(
                     &HashMap::from([(
                         "Service".to_string(),
-                        HashMap::from([(
-                            "ExecReload".to_string(),
-                            vec!["foobar".to_string()]
-                        )])
+                        HashMap::from([("ExecReload".to_string(), vec!["foobar".to_string()])])
                     )]),
                     &HashMap::from([(
                         "Service".to_string(),
-                        HashMap::from([(
-                            "ExecReload".to_string(),
-                            vec!["barfoo".to_string()]
-                        )])
+                        HashMap::from([("ExecReload".to_string(), vec!["barfoo".to_string()])])
                     )])
                 ) == super::UnitComparison::UnequalNeedsReload
             );
