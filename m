From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] switch-to-configuration-ng: Fix ExecReload check for added key
Date: Wed, 22 Apr 2026 23:06:56 +0000
Message-ID: <512578.patch.1086ea49e0d7@nixpkgs.nixlore.dev>
In-Reply-To: <512578@nixpkgs.nixlore.dev>
References: <512578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512578/commits/1086ea49e0d70da5627873753dc1febdd114d41b
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The branch handling "a key was added to an existing section" compared
the section name against "Exec" (the .nspawn section header) instead of
"Service", so adding ExecReload= to a [Service] that previously lacked
it still triggered a restart instead of a reload.

Add a unit test covering this path.
---
 .../sw/switch-to-configuration-ng/src/main.rs | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
index 348f7cae5d65..fce4abcd997c 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
@@ -604,7 +604,7 @@ fn compare_units(current_unit: &UnitInfo, new_unit: &UnitInfo) -> UnitComparison
                         return UnitComparison::UnequalNeedsRestart;
                     }
                 }
-            } else if section_name == "Exec"
+            } else if section_name == "Service"
                 && ini_cmp.len() == 1
                 && ini_cmp.contains_key("ExecReload")
             {
@@ -2668,6 +2668,23 @@ invalid
                 ) == super::UnitComparison::UnequalNeedsReload
             );
 
+            // ExecReload added to an existing [Service] section
+            assert!(
+                super::compare_units(
+                    &HashMap::from([(
+                        "Service".to_string(),
+                        HashMap::from([("ExecStart".to_string(), vec!["x".to_string()])])
+                    )]),
+                    &HashMap::from([(
+                        "Service".to_string(),
+                        HashMap::from([
+                            ("ExecStart".to_string(), vec!["x".to_string()]),
+                            ("ExecReload".to_string(), vec!["y".to_string()]),
+                        ])
+                    )]),
+                ) == super::UnitComparison::UnequalNeedsReload
+            );
+
             assert!(
                 super::compare_units(
                     &HashMap::from([(
