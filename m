From: "M0ustach3" <37956764+M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mysterium-node: init at 1.35.4
Date: Tue, 02 Sep 2025 17:41:59 +0000
Message-ID: <439658.patch.efe29d85ea31@nixpkgs.nixlore.dev>
In-Reply-To: <439658@nixpkgs.nixlore.dev>
References: <439658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439658/commits/efe29d85ea31c75c1ab1503a25f56e3e33d286e2
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mysterium-node/package.nix | 59 ++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/my/mysterium-node/package.nix

diff --git a/pkgs/by-name/my/mysterium-node/package.nix b/pkgs/by-name/my/mysterium-node/package.nix
new file mode 100644
index 000000000000..23b8e83c7929
--- /dev/null
+++ b/pkgs/by-name/my/mysterium-node/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mysterium-node";
+  version = "1.35.4";
+
+  src = fetchFromGitHub {
+    owner = "mysteriumnetwork";
+    repo = "node";
+    tag = finalAttrs.version;
+    hash = "sha256-VVma0cMaBJYRdMF5I6hZ6g3eO1FHY/s/YR3q7YigHoU=";
+  };
+
+  vendorHash = "sha256-ep8h0XLxNPBNOL+zVg7hAO+Jzr9UYRARF54enavjyvg=";
+
+  subPackages = [
+    "cmd/mysterium_node"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/mysteriumnetwork/node/metadata.Version=${finalAttrs.version}"
+    "-X github.com/mysteriumnetwork/node/metadata.BuildNumber=${finalAttrs.version}"
+    "-X github.com/mysteriumnetwork/node/metadata.BuildBranch=${finalAttrs.version}"
+    "-X github.com/mysteriumnetwork/node/metadata.BuildCommit=${finalAttrs.version}"
+  ];
+
+  tags = [
+    "netgo"
+  ];
+
+  env.CGO_ENABLED = 0;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    install -Dm755 $GOPATH/bin/mysterium_node $out/bin/mysterium-node
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Official implementation of distributed VPN network (dVPN) protocol";
+    homepage = "https://github.com/mysteriumnetwork/node";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      m0ustach3
+    ];
+    changelog = "https://github.com/mysteriumnetwork/node/releases/tag/${finalAttrs.version}";
+    mainProgram = "mysterium-node";
+  };
+})
