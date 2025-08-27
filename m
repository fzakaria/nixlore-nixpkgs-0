From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMavenPackage: use generate-cacerts.pl to populate trust store
Date: Wed, 27 Aug 2025 14:01:00 +0000
Message-ID: <437528.c3228340230@nixpkgs.nixlore.dev>
In-Reply-To: <437528@nixpkgs.nixlore.dev>
References: <437528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437528#issuecomment-3228340230
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't reproduce the same conditions causing `NIX_SSL_CERT_FILE` to point to some cacerts, but instead manually set it, and modified a hash to cause a rebuild, and trigger the code path:

```
diff --git a/pkgs/by-name/ma/maven/build-maven-package.nix b/pkgs/by-name/ma/maven/build-maven-package.nix
index 65fead0bfc8c..b646d4e97248 100644
--- a/pkgs/by-name/ma/maven/build-maven-package.nix
+++ b/pkgs/by-name/ma/maven/build-maven-package.nix
@@ -3,6 +3,7 @@
   stdenv,
   jdk,
   maven,
+  cacert,
   perl,
   writers,
 }:
@@ -59,6 +60,9 @@ let
           MAVEN_EXTRA_ARGS="-s=$mvnSettingsFile"
         fi
 
+        # HACK: remove
+        export NIX_SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
+
         # handle cacert by populating a trust store on the fly
         if [[ -n "''${NIX_SSL_CERT_FILE-}" ]] && [[ "''${NIX_SSL_CERT_FILE-}" != "/no-cert-file.crt" ]];then
           echo "using ''${NIX_SSL_CERT_FILE-} as trust store"
diff --git a/pkgs/by-name/s3/s3proxy/package.nix b/pkgs/by-name/s3/s3proxy/package.nix
index 6b76764f01b9..c5f0940ef67a 100644
--- a/pkgs/by-name/s3/s3proxy/package.nix
+++ b/pkgs/by-name/s3/s3proxy/package.nix
@@ -13,7 +13,7 @@ let
 in
 maven.buildMavenPackage {
   inherit pname version;
-  mvnHash = "sha256-OCFs1Q4NL5heP8AVvkQ+ZdhmPD2SNZMCF2gxjXpbfW4=";
+  mvnHash = "sha256-OCFa1Q4NL5heP8AVvkQ+ZdhmPD2SNZMCF2gxjXpbfW4=";
 
   src = fetchFromGitHub {
     owner = "gaul";
```

cc @deftdawg @leona-ya to reproduce with their setups.
