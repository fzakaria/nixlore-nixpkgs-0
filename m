From: "Myles Wirth" <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicle-concourse-adaptor: init at v0.6.6
Date: Tue, 17 Feb 2026 18:15:33 +0000
Message-ID: <491461.patch.914adbd3fb37@nixpkgs.nixlore.dev>
In-Reply-To: <491461@nixpkgs.nixlore.dev>
References: <491461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491461/commits/914adbd3fb37c609eb770cdfe5a652e4065c4c70
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ra/radicle-concourse-adaptor/package.nix  | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ra/radicle-concourse-adaptor/package.nix

diff --git a/pkgs/by-name/ra/radicle-concourse-adaptor/package.nix b/pkgs/by-name/ra/radicle-concourse-adaptor/package.nix
new file mode 100644
index 000000000000..f516bc9f691c
--- /dev/null
+++ b/pkgs/by-name/ra/radicle-concourse-adaptor/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildGoModule,
+  fetchgit,
+  gitMinimal,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "radicle-concourse-adapter";
+  version = "0.6.6";
+
+  src = fetchgit {
+    url = "https://seed.radicle.garden/z2woyw9Get9Q21VJzdbVz33b47xDb.git";
+    rev = "525e19167448f07fb87d9720c07b832a38332f5a";
+    hash = "sha256-sEMIKOC+/iXpxJspgH85pVGcfwyTVhZUioy2pgaeSuw=";
+  };
+
+  vendorHash = "sha256-IJzYLR9FVU/+00WbRSVIBUhGVAuNtkEIA3cjW7CGex8=";
+
+  subPackages = [ "cmd/concourse-adapter" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X radicle-concourse-adapter/pkg/version.Version=${finalAttrs.version}"
+    "-X radicle-concourse-adapter/pkg/version.BuildTime=1970-01-01"
+  ];
+
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+    gitMinimal
+  ];
+
+  postInstall = ''
+    mv $out/bin/concourse-adapter $out/bin/radicle-concourse-adapter
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = [ "--version" ];
+
+  meta = {
+    description = "A Concourse CI adapter for Radicle Broker";
+    homepage = "https://app.radicle.xyz/nodes/seed.radicle.garden/rad:z2woyw9Get9Q21VJzdbVz33b47xDb";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    mainProgram = "radicle-concourse-adapter";
+  };
+})
