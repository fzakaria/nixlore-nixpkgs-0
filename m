From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grpc-health-probe: init at 0.4.40
Date: Mon, 25 Aug 2025 13:20:38 +0000
Message-ID: <436778.patch.c18a6a581746@nixpkgs.nixlore.dev>
In-Reply-To: <436778@nixpkgs.nixlore.dev>
References: <436778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436778/commits/c18a6a58174642ca88ef23e10f7ba0ae64eb2a5d
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grpc-health-probe/package.nix | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/gr/grpc-health-probe/package.nix

diff --git a/pkgs/by-name/gr/grpc-health-probe/package.nix b/pkgs/by-name/gr/grpc-health-probe/package.nix
new file mode 100644
index 000000000000..cb140c3e492e
--- /dev/null
+++ b/pkgs/by-name/gr/grpc-health-probe/package.nix
@@ -0,0 +1,27 @@
+{
+  buildGoModule,
+  lib,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "grpc-health-probe";
+  version = "0.4.40";
+
+  src = fetchFromGitHub {
+    owner = "grpc-ecosystem";
+    repo = "grpc-health-probe";
+    rev = "v${version}";
+    hash = "sha256-Na0y8fL109flHGJOniEpLgs60xf1V0YlSBrX9iHtymM=";
+  };
+
+  vendorHash = "sha256-eIjDs14PEzoVaRYoxN03pDfYzg4VF1tgskLY9oIkMLE=";
+
+  meta = with lib; {
+    description = "command-line tool to perform health-checks for gRPC applications";
+    homepage = "https://github.com/grpc-ecosystem/grpc-health-probe";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ jpds ];
+    mainProgram = "grpc-health-probe";
+  };
+}
