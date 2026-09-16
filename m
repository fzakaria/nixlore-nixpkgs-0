From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdate: fix build on darwin
Date: Wed, 16 Sep 2026 14:53:45 +0000
Message-ID: <563936.patch.acbac2a7bd2b@nixpkgs.nixlore.dev>
In-Reply-To: <563936@nixpkgs.nixlore.dev>
References: <563936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563936/commits/acbac2a7bd2bfbf854d1a0b43c41174a9f9cd3f0
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdate/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/hd/hdate/package.nix b/pkgs/by-name/hd/hdate/package.nix
index f54a9f2951e6..f2d6a23ecddd 100644
--- a/pkgs/by-name/hd/hdate/package.nix
+++ b/pkgs/by-name/hd/hdate/package.nix
@@ -11,6 +11,11 @@ stdenv.mkDerivation (finalAttrs: {
     url = "https://sourceforge.net/projects/libhdate/files/libhdate/libhdate-${finalAttrs.version}/libhdate-${finalAttrs.version}.tar.bz2";
     sha256 = "3c930a8deb57c01896dc37f0d7804e5a330ee8e88c4ff610b71f9d2b02c17762";
   };
+
+  configureFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "--disable-hcal"
+  ];
+
   meta = {
     description = "Hebrew calendar and solar astronomical times library and utilities";
     homepage = "https://sourceforge.net/projects/libhdate/";
