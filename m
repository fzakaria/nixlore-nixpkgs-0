From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] luaPackages.lgi: Backport fix for GLib 2.86
Date: Mon, 06 Oct 2025 10:58:46 +0000
Message-ID: <449097.patch.16d9eb509b4f@nixpkgs.nixlore.dev>
In-Reply-To: <449097@nixpkgs.nixlore.dev>
References: <449097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449097/commits/16d9eb509b4f098bd207ac37f14143d024c08279
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index c0b710f89700..979cafdd18c7 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -298,6 +298,14 @@ in
         url = "https://github.com/psychon/lgi/commit/46a163d9925e7877faf8a4f73996a20d7cf9202a.patch";
         sha256 = "0gfvvbri9kyzhvq3bvdbj2l6mwvlz040dk4mrd5m9gz79f7w109c";
       })
+
+      # https://github.com/lgi-devs/lgi/issues/346
+      # https://gitlab.archlinux.org/archlinux/packaging/packages/lgi/-/issues/1
+      (fetchpatch {
+        name = "glib-2.86.0.patch";
+        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/lgi/-/raw/05a0c9df75883da235bacd4379b769e7d7713fb9/0001-Use-TypeClass.get-instead-of-.ref.patch";
+        hash = "sha256-Z1rNv0VzVrK41rV73KiPXq9yLaNxbTOFiSd6eLZyrbY=";
+      })
     ];
 
     # https://github.com/lgi-devs/lgi/pull/300
