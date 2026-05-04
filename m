From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openrefine: 3.9.5 -> 3.10.1
Date: Mon, 04 May 2026 10:54:58 +0000
Message-ID: <516451.patch.928171ee6c84@nixpkgs.nixlore.dev>
In-Reply-To: <516451@nixpkgs.nixlore.dev>
References: <516451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516451/commits/928171ee6c84395895403603bf5100b4236a5d2a
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrefine/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/openrefine/package.nix b/pkgs/by-name/op/openrefine/package.nix
index 95aefee4eb93..ade8dfc0936c 100644
--- a/pkgs/by-name/op/openrefine/package.nix
+++ b/pkgs/by-name/op/openrefine/package.nix
@@ -12,12 +12,12 @@
 
 let
   jdk = jdk17;
-  version = "3.9.5";
+  version = "3.10.1";
   src = fetchFromGitHub {
     owner = "openrefine";
     repo = "openrefine";
     rev = version;
-    hash = "sha256-548vOJf0mlk1AuuMjEXpsiVjft6UbJrUxh5mSca8Xbw=";
+    hash = "sha256-MyJlFTtdab9vpv135px/YskREXzQN5GA2ebAQGLnPu0=";
   };
 
   npmPkg = buildNpmPackage {
@@ -45,7 +45,7 @@ let
   };
 
 in
-maven.buildMavenPackage {
+maven.buildMavenPackage rec {
   inherit src version;
 
   pname = "openrefine";
@@ -56,7 +56,15 @@ maven.buildMavenPackage {
 
   mvnJdk = jdk;
   mvnParameters = "-pl !packaging";
-  mvnHash = "sha256-95lyc+pimtSM6v8S58bLG16/TotbHGa4EhHDzfxwPAk=";
+  mvnHash = "sha256-FvHM9pZ50kMv6RlPvpTWqrNM81WBZxArYDqtjHpFQjg=";
+  mvnFetchExtraArgs.env = {
+    inherit (env) SOURCE_DATE_EPOCH;
+  };
+
+  env = {
+    # fix for "date 1980-01-01T00:00:00Z is not within the valid range 1980-01-01T00:00:02Z to 2099-12-31T23:59:59Z"
+    SOURCE_DATE_EPOCH = "315532802"; # 1980-01-01T00:00:02Z
+  };
 
   nativeBuildInputs = [ makeWrapper ];
 
