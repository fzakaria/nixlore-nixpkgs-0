From: "connerohnesorge" <conneroisu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openapi2proto: init at 0.2.2
Date: Wed, 22 Jul 2026 00:37:06 +0000
Message-ID: <544391.patch.bc44bd736927@nixpkgs.nixlore.dev>
In-Reply-To: <544391@nixpkgs.nixlore.dev>
References: <544391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544391/commits/bc44bd736927512e7caae07ba92af0fefd956ae9
X-GitHub-Login: connerohnesorge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openapi2proto/package.nix | 34 +++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/op/openapi2proto/package.nix

diff --git a/pkgs/by-name/op/openapi2proto/package.nix b/pkgs/by-name/op/openapi2proto/package.nix
new file mode 100644
index 000000000000..377d487e0767
--- /dev/null
+++ b/pkgs/by-name/op/openapi2proto/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule (finalAttrs: {
+  pname = "openapi2proto";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "NYTimes";
+    repo = "openapi2proto";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1F0dBHTi4zlojTLZdv5MwNNlrzG4ryxAHMmOfSRSb0w=";
+  };
+
+  vendorHash = "sha256-qsef0ZYxDaVihhybKaaegs9enJqFA4e+N2zk7AcDgV4=";
+
+  subPackages = [ "cmd/openapi2proto" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "Tool for generating Protobuf v3 schema and gRPC service definitions from OpenAPI/Swagger specifications";
+    homepage = "https://github.com/NYTimes/openapi2proto";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ connerohnesorge ];
+    mainProgram = "openapi2proto";
+  };
+})
