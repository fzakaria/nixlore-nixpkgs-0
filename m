From: "Kevin Pita" <gitkevin@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgbot: init at 0.8.1
Date: Fri, 11 Sep 2026 00:07:48 +0000
Message-ID: <562037.patch.155afefa3200@nixpkgs.nixlore.dev>
In-Reply-To: <562037@nixpkgs.nixlore.dev>
References: <562037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562037/commits/155afefa320048a24e1f7d73682c4431f051c7c3
X-GitHub-Login: kevinpita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgbot/package.nix | 64 +++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/pg/pgbot/package.nix

diff --git a/pkgs/by-name/pg/pgbot/package.nix b/pkgs/by-name/pg/pgbot/package.nix
new file mode 100644
index 000000000000..2e72db23d42a
--- /dev/null
+++ b/pkgs/by-name/pg/pgbot/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  buildGo127Module,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "pgbot";
+  version = "0.8.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "pgrundev";
+    repo = "pgbot";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QJWJTSS92g7Ay2r5yckbRX5/JOUIBDTKGXpEzerZyKI=";
+  };
+
+  vendorHash = "sha256-iN6SE0ehjVVXkw8hHsUrCNXPV1Xchw6gxt92kVCQTV4=";
+
+  subPackages = [ "cmd/pgbot" ];
+
+  env.CGO_ENABLED = "0";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  checkPhase = ''
+    runHook preCheck
+    export GOFLAGS="''${GOFLAGS//-trimpath/}"
+    go test -p "$NIX_BUILD_CORES" ./...
+    runHook postCheck
+  '';
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd pgbot \
+      --bash <($out/bin/pgbot completion bash) \
+      --fish <($out/bin/pgbot completion fish) \
+      --zsh <($out/bin/pgbot completion zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "In-database observability for PostgreSQL";
+    homepage = "https://pgbot.dev";
+    changelog = "https://github.com/pgrundev/pgbot/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.kevinpita ];
+    mainProgram = "pgbot";
+  };
+})
