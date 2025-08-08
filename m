From: "Malte Poll" <1780588+malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stargz-snapshotter: init at 0.17.0
Date: Fri, 08 Aug 2025 17:30:35 +0000
Message-ID: <432055.patch.53ffab1718a2@nixpkgs.nixlore.dev>
In-Reply-To: <432055@nixpkgs.nixlore.dev>
References: <432055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432055/commits/53ffab1718a2a04d68aa84751fc05cf0543bd588
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/st/stargz-snapshotter/package.nix | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/st/stargz-snapshotter/package.nix

diff --git a/pkgs/by-name/st/stargz-snapshotter/package.nix b/pkgs/by-name/st/stargz-snapshotter/package.nix
new file mode 100644
index 000000000000..48c55108bfc8
--- /dev/null
+++ b/pkgs/by-name/st/stargz-snapshotter/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "stargz-snapshotter";
+  version = "0.17.0";
+
+  src = fetchFromGitHub {
+    owner = "containerd";
+    repo = "stargz-snapshotter";
+    tag = "v${version}";
+    hash = "sha256-5KxmUKb06ZSrYkfc3CV4XZLtwiznvRBAZ40L15icbYo=";
+  };
+
+  sourceRoot = "${src.name}/cmd";
+
+  vendorHash = "sha256-zcUi9hIwzOuytwgVQRhlJrn8q6rjdzWv4siHxWSIh1o=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/containerd/stargz-snapshotter/version.Version=${version}"
+    "-X github.com/containerd/stargz-snapshotter/version.Revision=${src.rev}"
+  ];
+
+  subPackages = [
+    "containerd-stargz-grpc"
+    "ctr-remote"
+    "stargz-fuse-manager"
+    "stargz-store"
+    "stargz-store/helper"
+  ];
+
+  postInstall = ''
+    mv $out/bin/helper $out/bin/stargz-store-helper
+  '';
+
+  meta = {
+    description = "Fast container image distribution plugin with lazy pulling.";
+    longDescription = ''
+      Stargz Snapshotter is a containerd snapshotter plugin which enables
+      lazy pulling of container images. It allows containers to launch
+      faster because the snapshotter can start containers before completing
+      the image pull.
+    '';
+    homepage = "https://github.com/containerd/stargz-snapshotter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ malt3 ];
+    platforms = lib.platforms.linux;
+    mainProgram = "containerd-stargz-grpc";
+  };
+}
