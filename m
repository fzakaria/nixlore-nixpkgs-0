From: "Janez Podhostnik" <janez.podhostnik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] skywalking-eyes: init at 0.8.0
Date: Wed, 04 Feb 2026 15:51:06 +0000
Message-ID: <486953.patch.ae6e4f2feb8e@nixpkgs.nixlore.dev>
In-Reply-To: <486953@nixpkgs.nixlore.dev>
References: <486953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486953/commits/ae6e4f2feb8ea5601045def0010883c490d15f9d
X-GitHub-Login: janezpodhostnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skywalking-eyes/package.nix | 50 +++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/sk/skywalking-eyes/package.nix

diff --git a/pkgs/by-name/sk/skywalking-eyes/package.nix b/pkgs/by-name/sk/skywalking-eyes/package.nix
new file mode 100644
index 000000000000..b3776fa334c1
--- /dev/null
+++ b/pkgs/by-name/sk/skywalking-eyes/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "skywalking-eyes";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "apache";
+    repo = "skywalking-eyes";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uk/tX1AfYfy4ARzyd9IZijFYBEsfrx/DX+QsTVg3Jc4=";
+  };
+
+  vendorHash = "sha256-sH9zV99XX7f8q7guBDkLAJ7Lr3eiQXSQ2+CGd2zphLk=";
+
+  subPackages = [ "cmd/license-eye" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/apache/skywalking-eyes/commands.version=${finalAttrs.version}"
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd license-eye \
+      --bash <($out/bin/license-eye completion bash) \
+      --zsh <($out/bin/license-eye completion zsh) \
+      --fish <($out/bin/license-eye completion fish)
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Check and fix license headers and resolve dependencies' licenses";
+    homepage = "https://github.com/apache/skywalking-eyes";
+    changelog = "https://github.com/apache/skywalking-eyes/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ janezp ];
+    mainProgram = "license-eye";
+  };
+})
