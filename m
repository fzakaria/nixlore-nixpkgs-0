From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] wcc: fetch the forgotten WVERSION bump for v0.0.11
Date: Sun, 30 Nov 2025 15:08:21 +0000
Message-ID: <466587.patch.4811eac0faac@nixpkgs.nixlore.dev>
In-Reply-To: <466587@nixpkgs.nixlore.dev>
References: <466587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466587/commits/4811eac0faac5e4ac79e93178f9d08f4f1662252
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wc/wcc/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/wc/wcc/package.nix b/pkgs/by-name/wc/wcc/package.nix
index 2587bfd5a6f0..2eda14d1272b 100644
--- a/pkgs/by-name/wc/wcc/package.nix
+++ b/pkgs/by-name/wc/wcc/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   rustPlatform,
   fetchFromGitHub,
+  fetchpatch2,
   cargo,
   capstone,
   libbfd,
@@ -38,6 +39,14 @@ stdenv.mkDerivation (finalAttrs: {
     readline
   ];
 
+  patches = [
+    # The upstream forgot to bump WVERSION in header before tagging `v0.0.11`.
+    (fetchpatch2 {
+      url = "https://github.com/endrazine/wcc/commit/4bea2dac8b49d82e4f72e42027d74fc654380f7b.patch?full_index=1";
+      hash = "sha256-RK0ue8hdK/G+njwGmWpaewclRHprO8aBdZ9vBGQIQOc=";
+    })
+  ];
+
   postPatch = ''
     cp ${./Cargo.lock} Cargo.lock
     sed -i src/wsh/include/libwitch/wsh.h src/wsh/scripts/INDEX \
