From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex: add riscv64-linux support
Date: Tue, 18 Aug 2026 02:44:01 +0000
Message-ID: <553781.patch.50180790e479@nixpkgs.nixlore.dev>
In-Reply-To: <553781@nixpkgs.nixlore.dev>
References: <553781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553781/commits/50180790e479edc1ca32da7dd333e0ec397a3c5a
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex/librusty_v8.nix             | 1 +
 pkgs/by-name/co/codex/librusty_v8_src_binding.nix | 1 +
 pkgs/by-name/co/codex/update-librusty.sh          | 2 ++
 3 files changed, 4 insertions(+)

diff --git a/pkgs/by-name/co/codex/librusty_v8.nix b/pkgs/by-name/co/codex/librusty_v8.nix
index 077f55a08f2b..88b95d60b50d 100644
--- a/pkgs/by-name/co/codex/librusty_v8.nix
+++ b/pkgs/by-name/co/codex/librusty_v8.nix
@@ -6,6 +6,7 @@ fetchLibrustyV8 {
   shas = {
     x86_64-linux = "0v5hi3s56b6yk7nh5n0wygh7fn0j41yyjz5903r227qv0yvzssaq";
     aarch64-linux = "1lvx9xjzv7ibqvg5jnaxqaaim0lw4dwfgf6kw0pjfdrkmm97s5xp";
+    riscv64-linux = "1lmx74mwavvx6rbwa7aq0pkjc58mxqy9hysbhpkhc3573360jdjh";
     aarch64-darwin = "043bgs3hcvrn1yzknrxchqnki8r9p7ggk9zbiaqwa8mqhlagin6c";
   };
 }
diff --git a/pkgs/by-name/co/codex/librusty_v8_src_binding.nix b/pkgs/by-name/co/codex/librusty_v8_src_binding.nix
index 2d6736cbd59b..26e2b94a1212 100644
--- a/pkgs/by-name/co/codex/librusty_v8_src_binding.nix
+++ b/pkgs/by-name/co/codex/librusty_v8_src_binding.nix
@@ -6,6 +6,7 @@ fetchLibrustyV8SrcBinding {
   shas = {
     x86_64-linux = "01l53l6nk4p5brpz2v3svqijx3hz5nqry8q7x12vdgbrwim849vp";
     aarch64-linux = "01l53l6nk4p5brpz2v3svqijx3hz5nqry8q7x12vdgbrwim849vp";
+    riscv64-linux = "01l53l6nk4p5brpz2v3svqijx3hz5nqry8q7x12vdgbrwim849vp";
     aarch64-darwin = "0krrb2vh4skvfmzwpcqkl55bg2gyn943drqa8snp16lwz06dynna";
   };
 }
diff --git a/pkgs/by-name/co/codex/update-librusty.sh b/pkgs/by-name/co/codex/update-librusty.sh
index 636ccd051e87..f329c14e9625 100755
--- a/pkgs/by-name/co/codex/update-librusty.sh
+++ b/pkgs/by-name/co/codex/update-librusty.sh
@@ -35,6 +35,7 @@ fetchLibrustyV8 {
   shas = {
     x86_64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/librusty_v8_release_x86_64-unknown-linux-gnu.a.gz)";
     aarch64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/librusty_v8_release_aarch64-unknown-linux-gnu.a.gz)";
+    riscv64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/librusty_v8_release_riscv64gc-unknown-linux-gnu.a.gz)";
     aarch64-darwin = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/librusty_v8_release_aarch64-apple-darwin.a.gz)";
   };
 }
@@ -53,6 +54,7 @@ fetchLibrustyV8SrcBinding {
   shas = {
     x86_64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/src_binding_release_x86_64-unknown-linux-gnu.rs)";
     aarch64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/src_binding_release_aarch64-unknown-linux-gnu.rs)";
+    riscv64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/src_binding_release_riscv64gc-unknown-linux-gnu.rs)";
     aarch64-darwin = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/src_binding_release_aarch64-apple-darwin.rs)";
   };
 }
