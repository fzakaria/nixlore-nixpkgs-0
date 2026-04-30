From: "Jack Maloney" <jmmaloney4@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rke2: fix BoringCrypto ldflag mismatch causing fatal startup error
Date: Thu, 30 Apr 2026 17:27:57 +0000
Message-ID: <515111.patch.d2552a975ef7@nixpkgs.nixlore.dev>
In-Reply-To: <515111@nixpkgs.nixlore.dev>
References: <515111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515111/commits/d2552a975ef73af5f6eb05ec4802c394a4631d01
X-GitHub-Login: jmmaloney4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When GOEXPERIMENT=boringcrypto is set, Go's runtime.Version() returns
a string like "go1.26.1-X:boringcrypto" instead of "go1.26.1". The
k3s ValidateGolang() check does an exact string comparison between the
UpstreamGolang ldflag and runtime.Version(), so the mismatch causes
rke2 to fatal immediately on startup.

Append "-X:boringcrypto" to the UpstreamGolang ldflag value to match
what runtime.Version() reports when built with BoringCrypto.

Fixes: https://github.com/NixOS/nixpkgs/issues/515110
---
 pkgs/applications/networking/cluster/rke2/builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/rke2/builder.nix b/pkgs/applications/networking/cluster/rke2/builder.nix
index e8b3809b6156..45ba9ca434b4 100644
--- a/pkgs/applications/networking/cluster/rke2/builder.nix
+++ b/pkgs/applications/networking/cluster/rke2/builder.nix
@@ -82,7 +82,7 @@ buildGoModule (finalAttrs: {
     "-X github.com/k3s-io/k3s/pkg/version.GitCommit=${lib.substring 0 6 rke2Commit}"
     "-X github.com/k3s-io/k3s/pkg/version.Program=${finalAttrs.pname}"
     "-X github.com/k3s-io/k3s/pkg/version.Version=v${finalAttrs.version}"
-    "-X github.com/k3s-io/k3s/pkg/version.UpstreamGolang=go${go.version}"
+    "-X github.com/k3s-io/k3s/pkg/version.UpstreamGolang=go${go.version}-X:boringcrypto"
     "-X github.com/rancher/rke2/pkg/images.DefaultRegistry=docker.io"
     "-X github.com/rancher/rke2/pkg/images.DefaultEtcdImage=rancher/hardened-etcd:${etcdVersion}"
     "-X github.com/rancher/rke2/pkg/images.DefaultKubernetesImage=rancher/hardened-kubernetes:${k8sImageTag}"
