From: "Maevi" <me@maevi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dockerTools.pullImage: add `ociArchive` parameter
Date: Mon, 27 Oct 2025 01:17:32 +0000
Message-ID: <456052.patch.82585bf2305d@nixpkgs.nixlore.dev>
In-Reply-To: <456052@nixpkgs.nixlore.dev>
References: <456052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456052/commits/82585bf2305d67158a79c4510d8f6557756139ec
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../images/dockertools.section.md             |  8 ++++
 pkgs/build-support/docker/default.nix         | 48 +++++++++++++------
 2 files changed, 41 insertions(+), 15 deletions(-)

diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
index 091c9fc6d62d..849e92dd03ec 100644
--- a/doc/build-helpers/images/dockertools.section.md
+++ b/doc/build-helpers/images/dockertools.section.md
@@ -864,6 +864,7 @@ See [](#ex-dockerTools-pullImage-nixprefetchdocker) for a tool that can help gat
 
 : Specifies the tag that will be used for the image after it has been downloaded.
   This only applies after the image is downloaded, and is not used to identify the image to be downloaded in the registry.
+  Has no effect if `ociArchive` is `true`.
 
   _Default value:_ `"latest"`.
 
@@ -883,6 +884,13 @@ See [](#ex-dockerTools-pullImage-nixprefetchdocker) for a tool that can help gat
 
   _Default value:_ the same value from `pkgs.go.GOARCH`.
 
+`ociArchive` (Boolean; _optional_)
+
+: Used to save the image as an [OCI-compatible archive](https://github.com/containers/image/blob/main/docs/containers-transports.5.md#oci-archivepathreference) rather than a docker-save(1) formatted file.
+  This is useful for preserving the specified `imageDigest`, since docker-save(1) files do not store digest information.
+
+  _Default value:_ `false`.
+
 `tlsVerify` (Boolean; _optional_)
 
 : Used to enable or disable HTTPS and TLS certificate verification when communicating with the chosen Docker registry.
diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index ccc6709160ba..3ac755185091 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -153,14 +153,18 @@ rec {
         os ? "linux",
         # Image architecture, defaults to the architecture of the `hostPlatform` when unset
         arch ? defaultArchitecture,
-        # This is used to set name to the pulled image
+        # Whether to save the image as an oci-archive with a digest, rather than as a docker-archive with a tag
+        ociArchive ? false,
+        # This is used to set a name for the pulled image
         finalImageName ? imageName,
-        # This used to set a tag to the pulled image
+        # This is used to set a tag for the pulled image, if `ociArchive` is false
         finalImageTag ? "latest",
         # This is used to disable TLS certificate verification, allowing access to http registries on (hopefully) trusted networks
         tlsVerify ? true,
 
-        name ? fixName "docker-image-${finalImageName}-${finalImageTag}.tar",
+        name ? fixName "docker-image-${finalImageName}-${
+          if ociArchive then imageDigest else finalImageTag
+        }.tar",
       }:
 
       runCommand name
@@ -177,19 +181,33 @@ rec {
           SSL_CERT_FILE = "${cacert.out}/etc/ssl/certs/ca-bundle.crt";
 
           sourceURL = "docker://${imageName}@${imageDigest}";
-          destNameTag = "${finalImageName}:${finalImageTag}";
         }
-        ''
-          skopeo \
-            --insecure-policy \
-            --tmpdir=$TMPDIR \
-            --override-os ${os} \
-            --override-arch ${arch} \
-            copy \
-            --src-tls-verify=${lib.boolToString tlsVerify} \
-            "$sourceURL" "docker-archive://$out:$destNameTag" \
-            | cat  # pipe through cat to force-disable progress bar
-        ''
+        (
+          ''
+            skopeo \
+              --insecure-policy \
+              --tmpdir=$TMPDIR \
+              --override-os ${os} \
+              --override-arch ${arch} \
+              copy \
+              --preserve-digests=${lib.boolToString ociArchive} \
+              --src-tls-verify=${lib.boolToString tlsVerify} \
+              "$sourceURL" "${
+                if ociArchive then
+                  "oci-archive://$out:$imageName@$imageDigest"
+                else
+                  "docker-archive://$out:$imageName:$imageTag"
+              }" \
+              | cat  # pipe through cat to force-disable progress bar
+
+          ''
+          + lib.optionalString ociArchive ''
+            # ensure fetched archive is reproducible
+            mkdir "$TMPDIR/image"
+            tar -C "$TMPDIR/image" -xf $out
+            tar -C "$TMPDIR/image" -cf $out --sort=name --mtime='1970-01-01 UTC' --numeric-owner --owner=0 --group=0 --format=gnu .
+          ''
+        )
     );
 
   # We need to sum layer.tar, not a directory, hence tarsum instead of nix-hash.
