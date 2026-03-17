From: "Fabio Batista" <fabio@atelie.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mgccli: init at 0.61.2
Date: Tue, 17 Mar 2026 17:43:04 +0000
Message-ID: <500774.patch.245dbc348f57@nixpkgs.nixlore.dev>
In-Reply-To: <500774@nixpkgs.nixlore.dev>
References: <500774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500774/commits/245dbc348f57bb379cad8fba828c76e1b8d31f90
X-GitHub-Login: fabiob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mg/mgccli/package.nix | 55 ++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/mg/mgccli/package.nix

diff --git a/pkgs/by-name/mg/mgccli/package.nix b/pkgs/by-name/mg/mgccli/package.nix
new file mode 100644
index 000000000000..3776f4462d3b
--- /dev/null
+++ b/pkgs/by-name/mg/mgccli/package.nix
@@ -0,0 +1,55 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  runCommand,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mgc";
+  version = "0.61.2";
+
+  src = fetchFromGitHub {
+    owner = "MagaluCloud";
+    repo = "magalu";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-quDsKFpGbTjtuez4PbdxLtWfBzflxfrfa8gbrxRj9zs=";
+  };
+
+  modRoot = "./mgc/cli";
+
+  proxyVendor = true;
+  vendorHash = "sha256-4DkEG7hCcSRmKsOrURql9jq8jGxzc/gVGxCyUBsA0F8=";
+
+  tags = [ "embed" ];
+  ldflags = [
+    "-s"
+    "-w"
+    "-X"
+    "main.RawVersion=v${finalAttrs.version}"
+  ];
+  subPackages = [ "." ];
+
+  postInstall = ''
+    mv $out/bin/cli $out/bin/mgc
+  '';
+
+  passthru.tests = {
+    simple = runCommand "${finalAttrs.pname}-test" { } ''
+      ${finalAttrs.finalPackage}/bin/mgc --version
+      touch $out
+    '';
+  };
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = with lib; {
+    description = "Interact with Magalu Cloud (MGC) services through the command line";
+    license = licenses.gpl3Plus;
+    homepage = "https://github.com/MagaluCloud/mgccli";
+    mainProgram = "mgc";
+    maintainers = with maintainers; [ fabiob ];
+  };
+})
