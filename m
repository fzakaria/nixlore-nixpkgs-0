From: "Maevi" <me@maevi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-prefetch-docker: add `--oci-archive` argument
Date: Mon, 27 Oct 2025 01:17:33 +0000
Message-ID: <456052.patch.118e80dab8e5@nixpkgs.nixlore.dev>
In-Reply-To: <456052@nixpkgs.nixlore.dev>
References: <456052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456052/commits/118e80dab8e5a7994cecd774188d3ca7c9ddc3db
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/nix-prefetch-docker | 27 ++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/docker/nix-prefetch-docker b/pkgs/build-support/docker/nix-prefetch-docker
index ecafaae5d3c9..3daf277ae61f 100755
--- a/pkgs/build-support/docker/nix-prefetch-docker
+++ b/pkgs/build-support/docker/nix-prefetch-docker
@@ -24,6 +24,7 @@ Options:
       --image-digest digest     Image digest
       --final-image-name name   Desired name of the image
       --final-image-tag tag     Desired image tag
+      --oci-archive             Save the image as an OCI-compatible archive
       --json                    Output result in json format instead of nix
       --quiet                   Only print the final result
 "
@@ -60,6 +61,7 @@ for arg; do
             --image-digest) argfun=set_imageDigest;;
             --final-image-name) argfun=set_finalImageName;;
             --final-image-tag) argfun=set_finalImageTag;;
+            --oci-archive) ociArchive=true;;
             --quiet) QUIET=true;;
             --json) format=json;;
             --help) usage; exit;;
@@ -128,10 +130,27 @@ trap "rm -rf \"$tmpPath\"" EXIT
 
 tmpFile="$tmpPath/$(get_name $finalImageName $finalImageTag)"
 
+if test -z "$ociArchive"; then
+    preserveDigests=false
+    destUrl="docker-archive://$tmpFile:$finalImageName:$finalImageTag"
+else
+    preserveDigests=true
+    destUrl="oci-archive://$tmpFile:$finalImageName@$imageDigest"
+fi
+
 if test -z "$QUIET"; then
-    skopeo --insecure-policy --tmpdir=$TMPDIR --override-os ${os} --override-arch ${arch} copy "$sourceUrl" "docker-archive://$tmpFile:$finalImageName:$finalImageTag" >&2
+    skopeo --insecure-policy --tmpdir=$TMPDIR --override-os ${os} --override-arch ${arch} copy --preserve-digests=${preserveDigests} "$sourceUrl" "$destUrl" >&2
+else
+    skopeo --insecure-policy --tmpdir=$TMPDIR --override-os ${os} --override-arch ${arch} copy --preserve-digests=${preserveDigests} "$sourceUrl" "$destUrl" > /dev/null
+fi
+
+if test -z "$ociArchive"; then
+    ociArchive=false
 else
-    skopeo --insecure-policy --tmpdir=$TMPDIR --override-os ${os} --override-arch ${arch} copy "$sourceUrl" "docker-archive://$tmpFile:$finalImageName:$finalImageTag" > /dev/null
+    # Ensure fetched archive is reproducible
+    mkdir "$tmpPath/image"
+    tar -C "$tmpPath/image" -xf $tmpFile
+    tar -C "$tmpPath/image" -cf $tmpFile --sort=name --mtime='1970-01-01 UTC' --numeric-owner --owner=0 --group=0 --format=gnu .
 fi
 
 # Compute the hash.
@@ -157,6 +176,7 @@ cat <<EOF
   hash = "$imageHash";
   finalImageName = "$finalImageName";
   finalImageTag = "$finalImageTag";
+  ociArchive = $ociArchive;
 }
 EOF
 
@@ -168,7 +188,8 @@ cat <<EOF
   "imageDigest": "$imageDigest",
   "hash": "$imageHash",
   "finalImageName": "$finalImageName",
-  "finalImageTag": "$finalImageTag"
+  "finalImageTag": "$finalImageTag",
+  "ociArchive": $ociArchive
 }
 EOF
 
