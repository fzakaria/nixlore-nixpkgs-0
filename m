From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.vectorchord: fix build with rustc 1.96
Date: Tue, 30 Jun 2026 16:17:22 +0000
Message-ID: <537113.patch.6a3be5009e32@nixpkgs.nixlore.dev>
In-Reply-To: <537113@nixpkgs.nixlore.dev>
References: <537113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537113/commits/6a3be5009e3295b6619fe14bbe85d53fb5acbea1
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...d-fix-target-features-for-rustc-1.96.patch | 26 +++++++++++++++++++
 .../postgresql/ext/vectorchord/package.nix    |  5 ++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/vectorchord/0001-build-fix-target-features-for-rustc-1.96.patch

diff --git a/pkgs/servers/sql/postgresql/ext/vectorchord/0001-build-fix-target-features-for-rustc-1.96.patch b/pkgs/servers/sql/postgresql/ext/vectorchord/0001-build-fix-target-features-for-rustc-1.96.patch
new file mode 100644
index 000000000000..b1eb87dc510d
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/vectorchord/0001-build-fix-target-features-for-rustc-1.96.patch
@@ -0,0 +1,26 @@
+From 47ddb993b550a2b41a8b97397c6b1c8ec27b66f2 Mon Sep 17 00:00:00 2001
+From: Yaroslav Bolyukin <iam@lach.pw>
+Date: Tue, 30 Jun 2026 18:01:55 +0200
+Subject: [PATCH] build: fix target features for rustc 1.96
+
+Signed-off-by: Yaroslav Bolyukin <iam@lach.pw>
+---
+ crates/simd_macros/src/target.rs | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/crates/simd_macros/src/target.rs b/crates/simd_macros/src/target.rs
+index 0f3c60c..e11262b 100644
+--- a/crates/simd_macros/src/target.rs
++++ b/crates/simd_macros/src/target.rs
+@@ -23,7 +23,7 @@ pub const TARGET_CPUS: &[TargetCpu] = &[
+         target_cpu: "v4",
+         target_arch: "x86_64",
+         target_features: &[
+-            "avx512bw", "avx512cd", "avx512dq", "avx512vl", // simd
++            "avx512f", "avx512bw", "avx512cd", "avx512dq", "avx512vl", // simd
+             "bmi1", "bmi2", "lzcnt", "movbe", "popcnt", // bit-operations
+         ],
+     },
+-- 
+2.54.0
+
diff --git a/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix b/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix
index 1dd1d6283a81..5c540b458329 100644
--- a/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix
+++ b/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix
@@ -23,6 +23,11 @@ buildPgrxExtension (finalAttrs: {
 
   cargoHash = "sha256-IXOCzKJArNOcb/2TcJbLz1XdCquUpyF/cLHYU5vmlko=";
 
+  patches = [
+    # Build is broken with rustc 1.96, upstream fix PR: https://github.com/supervc-stack/VectorChord/pull/467
+    ./0001-build-fix-target-features-for-rustc-1.96.patch
+  ];
+
   # Include upgrade scripts in the final package
   # https://github.com/supervc-stack/VectorChord/blob/0.5.0/crates/make/src/main.rs#L366
   postInstall = ''
