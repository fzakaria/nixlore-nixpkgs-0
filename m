From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightdm: Fix switching users
Date: Sat, 15 Aug 2026 03:03:14 +0000
Message-ID: <552861.patch.56efa0b31b3a@nixpkgs.nixlore.dev>
In-Reply-To: <552861@nixpkgs.nixlore.dev>
References: <552861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552861/commits/56efa0b31b3ae8be593dcab4d7561235e2ca91b5
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See ubuntu/lightdm issue 400.

Since systemd v246, CanMultiSession became a hidden, always-true
property that GetAll calls cannot fetch, and thus lightdm disabled
user switching unconditionally.
---
 pkgs/by-name/li/lightdm/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lightdm/package.nix b/pkgs/by-name/li/lightdm/package.nix
index 4dec7936bfdc..5012dcd2c4d3 100644
--- a/pkgs/by-name/li/lightdm/package.nix
+++ b/pkgs/by-name/li/lightdm/package.nix
@@ -121,12 +121,18 @@ stdenv.mkDerivation (finalAttrs: {
     "localstatedir=\${TMPDIR}"
   ];
 
-  prePatch = ''
+  postPatch = ''
     substituteInPlace autogen.sh \
       --replace-fail "which" "${buildPackages.busybox}/bin/which"
 
     substituteInPlace src/shared-data-manager.c \
       --replace-fail /bin/rm ${busybox}/bin/rm
+
+    # Fix switching users
+    # https://github.com/ubuntu/lightdm/pull/454
+    substituteInPlace src/lightdm.c --replace-fail \
+      "gboolean can_multi_session = login1_seat_get_can_multi_session (login1_seat);" \
+      "gboolean can_multi_session = TRUE;"
   '';
 
   postInstall = ''
