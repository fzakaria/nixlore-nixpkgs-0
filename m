From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] ytui-music: fix build
Date: Wed, 10 Dec 2025 00:55:00 +0000
Message-ID: <469452.patch.f31fc002ede4@nixpkgs.nixlore.dev>
In-Reply-To: <469452@nixpkgs.nixlore.dev>
References: <469452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469452/commits/f31fc002ede4c47729c36352d1a09edb0f2a04bb
X-GitHub-Login: lafoush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d81158d9dc2084cd0a0b176a3f52af90b583ddfe)
---
 ...rors-in-ui-mod-rs-for-rust-1-80-plus.patch | 26 +++++++++++++++++++
 pkgs/by-name/yt/ytui-music/package.nix        |  5 ++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/yt/ytui-music/fix-implicit-autoref-errors-in-ui-mod-rs-for-rust-1-80-plus.patch

diff --git a/pkgs/by-name/yt/ytui-music/fix-implicit-autoref-errors-in-ui-mod-rs-for-rust-1-80-plus.patch b/pkgs/by-name/yt/ytui-music/fix-implicit-autoref-errors-in-ui-mod-rs-for-rust-1-80-plus.patch
new file mode 100644
index 000000000000..9959dac09cb1
--- /dev/null
+++ b/pkgs/by-name/yt/ytui-music/fix-implicit-autoref-errors-in-ui-mod-rs-for-rust-1-80-plus.patch
@@ -0,0 +1,26 @@
+From 474521f42376b8a374382994313484aa4bba9c85 Mon Sep 17 00:00:00 2001
+From: LATex <leandro.recebe@gmail.com>
+Date: Sat, 11 Oct 2025 20:34:31 -0300
+Subject: [PATCH] Fix implicit autoref errors in ui/mod.rs for Rust 1.80+
+
+---
+ front-end/src/ui/mod.rs | 6 +++---
+ 1 file changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/front-end/src/ui/mod.rs b/front-end/src/ui/mod.rs
+index 81a56e001a7b892d24eeb0404d2bc069fe9c07a3..296fd4711db0d9380b74e07ae933df161b437b36 100644
+--- a/front-end/src/ui/mod.rs
++++ b/front-end/src/ui/mod.rs
+@@ -215,9 +215,9 @@ pub fn draw_ui(state: &mut Arc<Mutex<State>>, cvar: &mut Arc<Condvar>) {
+                 let state_ptr = &mut state_unlocked as *mut std::sync::MutexGuard<'_, State<'_>>;
+                 let (mut music_state, mut playlist_state, mut artist_state);
+                 unsafe {
+-                    music_state = &mut (*state_ptr).musicbar.1;
+-                    playlist_state = &mut (*state_ptr).playlistbar.1;
+-                    artist_state = &mut (*state_ptr).artistbar.1;
++                    music_state = &mut (&mut (*state_ptr)).musicbar.1;
++                    playlist_state = &mut (&mut (*state_ptr)).playlistbar.1;
++                    artist_state = &mut (&mut (*state_ptr)).artistbar.1;
+                 }
+ 
+                 let music_table = MiddleLayout::get_music_container(&mut state_unlocked);
diff --git a/pkgs/by-name/yt/ytui-music/package.nix b/pkgs/by-name/yt/ytui-music/package.nix
index b1588d96e2fe..f7487780f2ca 100644
--- a/pkgs/by-name/yt/ytui-music/package.nix
+++ b/pkgs/by-name/yt/ytui-music/package.nix
@@ -28,6 +28,11 @@ rustPlatform.buildRustPackage rec {
     "--skip=tests::inspect_server_list"
   ];
 
+  patches = [
+    # This patch comes from https://github.com/sudipghimire533/ytui-music/pull/57, which was unmerged.
+    ./fix-implicit-autoref-errors-in-ui-mod-rs-for-rust-1-80-plus.patch
+  ];
+
   nativeBuildInputs = [
     pkg-config
     makeBinaryWrapper
