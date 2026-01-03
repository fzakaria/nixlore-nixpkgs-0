From: "Aiden Schembri" <aiden.schembri.23@um.edu.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vesktop: remove patch https://github.com/Vencord/Vesktop/commit/d83aa6675eaf4701a5cec2f0bf9f9d2d7845710d
Date: Sat, 03 Jan 2026 09:38:56 +0000
Message-ID: <476541.patch.ae70237aa2e4@nixpkgs.nixlore.dev>
In-Reply-To: <476541@nixpkgs.nixlore.dev>
References: <476541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476541/commits/ae70237aa2e41295348de7182181110a0861262c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2659e308c81a9ac8311fc441ac09242287529735)
---
 .../ve/vesktop/fix_read_only_settings.patch   | 19 -------------------
 1 file changed, 19 deletions(-)
 delete mode 100644 pkgs/by-name/ve/vesktop/fix_read_only_settings.patch

diff --git a/pkgs/by-name/ve/vesktop/fix_read_only_settings.patch b/pkgs/by-name/ve/vesktop/fix_read_only_settings.patch
deleted file mode 100644
index f36a7e928099..000000000000
--- a/pkgs/by-name/ve/vesktop/fix_read_only_settings.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-diff --git a/src/main/settings.ts b/src/main/settings.ts
-index 6fad97f..dfc64e3 100644
---- a/src/main/settings.ts
-+++ b/src/main/settings.ts
-@@ -26,8 +26,12 @@ function loadSettings<T extends object = any>(file: string, name: string) {
- 
-     const store = new SettingsStore(settings);
-     store.addGlobalChangeListener(o => {
--        mkdirSync(dirname(file), { recursive: true });
--        writeFileSync(file, JSON.stringify(o, null, 4));
-+        try {
-+            mkdirSync(dirname(file), { recursive: true });
-+            writeFileSync(file, JSON.stringify(o, null, 4));
-+        } catch (e) {
-+            console.error("Nix: Failed to write settings.", e);
-+        }
-     });
- 
-     return store;
