From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/27] build-support/appimage: remove assertMsg usage
Date: Tue, 26 May 2026 18:28:28 +0000
Message-ID: <524535.patch.f7f010d75a2a@nixpkgs.nixlore.dev>
In-Reply-To: <524535@nixpkgs.nixlore.dev>
References: <524535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524535/commits/f7f010d75a2a7cd2061e0af3e8a9199b2cd10d35
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/appimage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 2ca83c4fe503..9e6931d4d788 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -39,9 +39,9 @@ rec {
       src,
       ...
     }:
-    assert lib.assertMsg (
+    assert
       name == null
-    ) "The `name` argument is deprecated. Use `pname` and `version` instead to construct the name.";
+      || throw "The `name` argument is deprecated. Use `pname` and `version` instead to construct the name.";
     pkgs.runCommand "${pname}-${version}-extracted"
       {
         nativeBuildInputs = [ appimage-exec ];
