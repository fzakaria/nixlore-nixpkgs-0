From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] epm: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:08:31 +0000
Message-ID: <600690.patch.6d1e67fb4326@nixpkgs.nixlore.dev>
In-Reply-To: <600690@nixpkgs.nixlore.dev>
References: <600690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600690/commits/6d1e67fb43265490f354f60b5852875e556318ff
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ep/epm/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ep/epm/package.nix b/pkgs/by-name/ep/epm/package.nix
index 35d36a1e7737..f1a0dd41afb8 100644
--- a/pkgs/by-name/ep/epm/package.nix
+++ b/pkgs/by-name/ep/epm/package.nix
@@ -30,8 +30,17 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [ rpm ];
 
+  # Programs that epm runs, otherwise searched in PATH
+  configureFlags = [
+    "ac_cv_path_RPM=${lib.getExe' rpm "rpm"}"
+    "ac_cv_path_RPMBUILD=${lib.getExe' rpm "rpmbuild"}"
+  ];
+
   meta = {
     description = "ESP Package Manager generates distribution archives for a variety of platforms";
     homepage = "https://jimjag.github.io/epm/";
