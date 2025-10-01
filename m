From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-backend: init at 0.1.3
Date: Wed, 01 Oct 2025 15:06:01 +0000
Message-ID: <447753.patch.2b2f2574bf36@nixpkgs.nixlore.dev>
In-Reply-To: <447753@nixpkgs.nixlore.dev>
References: <447753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447753/commits/2b2f2574bf3601e8b4ab54e43ccadc048473abd3
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: cinereal <cinereal@riseup.net>
---
 pkgs/by-name/te/terraform-backend/package.nix | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/te/terraform-backend/package.nix

diff --git a/pkgs/by-name/te/terraform-backend/package.nix b/pkgs/by-name/te/terraform-backend/package.nix
new file mode 100644
index 000000000000..b04dbacb048f
--- /dev/null
+++ b/pkgs/by-name/te/terraform-backend/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "terraform-backend";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "nimbolus";
+    repo = "terraform-backend";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-S3ih7dLSQs3xJMHyQyWy43OG1maizBPVT8IsrWcSRUM=";
+  };
+
+  vendorHash = "sha256-5L8MNhjEPI3OOmtHdkB9ZQp02d7nzPp5h0/gVHTiCws=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp "$GOPATH/bin/cmd" $out/bin/terraform-backend
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "State backend server which implements the Terraform HTTP backend API with pluggable modules for authentication, storage, locking and state encryption";
+    homepage = "https://github.com/nimbolus/terraform-backend";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ kiara ];
+    mainProgram = "terraform-backend";
+  };
+})
