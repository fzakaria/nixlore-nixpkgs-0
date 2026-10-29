From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] make-initrd-ng: format with rustfmt
Date: Thu, 29 Oct 2026 06:09:38 +0000
Message-ID: <580394.patch.0835e2960fc8@nixpkgs.nixlore.dev>
In-Reply-To: <580394@nixpkgs.nixlore.dev>
References: <580394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580394/commits/0835e2960fc8906ec1313530877e400b831e9750
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/build-support/kernel/make-initrd-ng/src/main.rs | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/kernel/make-initrd-ng/src/main.rs b/pkgs/build-support/kernel/make-initrd-ng/src/main.rs
index d190511fb683..4994da4033d8 100644
--- a/pkgs/build-support/kernel/make-initrd-ng/src/main.rs
+++ b/pkgs/build-support/kernel/make-initrd-ng/src/main.rs
@@ -315,13 +315,10 @@ fn main() -> eyre::Result<()> {
     let args: Vec<String> = env::args().collect();
     let contents =
         fs::read(&args[1]).wrap_err_with(|| format!("failed to open file {:?}", &args[1]))?;
-    let input = serde_json::from_slice::<Vec<StoreInput>>(&contents)
-        .wrap_err_with(|| {
-            let text = String::from_utf8_lossy(&contents);
-            format!("failed to parse JSON '{}' in {:?}",
-                text,
-                &args[1])
-        })?;
+    let input = serde_json::from_slice::<Vec<StoreInput>>(&contents).wrap_err_with(|| {
+        let text = String::from_utf8_lossy(&contents);
+        format!("failed to parse JSON '{}' in {:?}", text, &args[1])
+    })?;
     let output = &args[2];
     let out_path = Path::new(output);
 
