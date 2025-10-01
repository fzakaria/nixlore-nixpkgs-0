From: "Amund Hov" <amund.hov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Include all usr/ paths when merging FHS envs.
Date: Wed, 01 Oct 2025 15:22:32 +0000
Message-ID: <447756.patch.ca208a19d6e9@nixpkgs.nixlore.dev>
In-Reply-To: <447756@nixpkgs.nixlore.dev>
References: <447756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447756/commits/ca208a19d6e90c81d059d9915b4de799616b590c
X-GitHub-Login: amundhov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Include all paths under usr/ in the same clause as opt/ to cover more
proprietary applications ( e.g. depending on stuff in /usr/local/ or
/usr/FOO/ )
---
 .../build-fhsenv-bubblewrap/rootfs-builder/src/main.rs | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs b/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs
index ab11ba807350..adc780d8604c 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs
@@ -213,7 +213,15 @@ fn remap_multilib_path(root: &Path, p: &Path) -> Option<PathBuf> {
         return Some(PathBuf::from("usr/").join(libdir).join(no_lib));
     }
 
-    if p.starts_with("etc/") || p.starts_with("opt/") {
+    if p.starts_with("etc/") {
+        return Some(p.into());
+    }
+
+    if p.starts_with("usr/")  || p.starts_with("opt/") {
+        // Useful when proprietary code has a hardcoded path dependency.
+        // They are often put in places like
+        // /opt/FOO  /usr/local/ /usr/FOO etc
+        // Should really make these paths configurable through ATTRS file.
         return Some(p.into());
     }
 
