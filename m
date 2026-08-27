From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] svn-all-fast-export: do not build bundle on darwin
Date: Thu, 27 Aug 2026 12:06:02 +0000
Message-ID: <557029.patch.1f20f67ef1a5@nixpkgs.nixlore.dev>
In-Reply-To: <557029@nixpkgs.nixlore.dev>
References: <557029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557029/commits/1f20f67ef1a56a12d2420a122dfea65d08fb00c6
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/svn-all-fast-export/default.nix         | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/version-management/svn-all-fast-export/default.nix b/pkgs/applications/version-management/svn-all-fast-export/default.nix
index a5a69cc512d8..f1ee54731663 100644
--- a/pkgs/applications/version-management/svn-all-fast-export/default.nix
+++ b/pkgs/applications/version-management/svn-all-fast-export/default.nix
@@ -36,6 +36,9 @@ stdenv.mkDerivation {
     "VERSION=${version}"
     "APR_INCLUDE=${apr.dev}/include/apr-1"
     "SVN_INCLUDE=${subversion.dev}/include/subversion-1"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "CONFIG-=app_bundle"
   ];
 
   env.NIX_LDFLAGS = "-lsvn_fs-1";
