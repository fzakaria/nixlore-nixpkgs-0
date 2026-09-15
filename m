From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rke2: ETCD_VERSION -> ETCD_IMAGE_TAG
Date: Tue, 15 Sep 2026 21:53:46 +0000
Message-ID: <563724.patch.ce8976972db3@nixpkgs.nixlore.dev>
In-Reply-To: <563724@nixpkgs.nixlore.dev>
References: <563724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563724/commits/ce8976972db318ddcc891d9774688720cd0eb398
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been changed in all RKE2 versions
---
 pkgs/applications/networking/cluster/rke2/update-script.sh | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/update-script.sh b/pkgs/applications/networking/cluster/rke2/update-script.sh
index 2290890003b3..60df9b4f428c 100755
--- a/pkgs/applications/networking/cluster/rke2/update-script.sh
+++ b/pkgs/applications/networking/cluster/rke2/update-script.sh
@@ -33,8 +33,6 @@ set +u
 source scripts/version.sh
 set -u
 
-ETCD_BUILD=$(grep "images.DefaultEtcdImage" scripts/build-binary | sed 's/.*-\(build[0-9]*\)$/\1/')
-ETCD_VERSION="${ETCD_VERSION}-${ETCD_BUILD}"
 cd ${WORKDIR}
 
 FAKE_HASH="sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
@@ -67,7 +65,7 @@ cat << EOF > "${WORKDIR}/1_${MINOR_VERSION}/versions.nix"
   rke2TarballHash = "${STORE_HASH}";
   rke2VendorHash = "${FAKE_HASH}";
   k8sImageTag = "${KUBERNETES_IMAGE_TAG}";
-  etcdVersion = "${ETCD_VERSION}";
+  etcdVersion = "${ETCD_IMAGE_TAG}";
   pauseVersion = "${PAUSE_VERSION}";
   ccmVersion = "${CCM_VERSION}";
   dockerizedVersion = "${DOCKERIZED_VERSION}";
