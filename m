From: "Sebastian Mossburger" <sebastian-markgraf@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grpc-health-probe: init grpc-health-probe at 0.4.39
Date: Tue, 12 Aug 2025 07:49:51 +0000
Message-ID: <433020.patch.1fb6c9a27802@nixpkgs.nixlore.dev>
In-Reply-To: <433020@nixpkgs.nixlore.dev>
References: <433020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433020/commits/1fb6c9a2780223c7e6f688849172fbc513938227
X-GitHub-Login: sebimarkgraf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grpc-health-probe/package.nix | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/gr/grpc-health-probe/package.nix

diff --git a/pkgs/by-name/gr/grpc-health-probe/package.nix b/pkgs/by-name/gr/grpc-health-probe/package.nix
new file mode 100644
index 000000000000..85031450722c
--- /dev/null
+++ b/pkgs/by-name/gr/grpc-health-probe/package.nix
@@ -0,0 +1,25 @@
+{
+  fetchFromGitHub,
+  buildGoModule,
+  lib,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "grpc-health-probe";
+  version = "0.4.39";
+  src = fetchFromGitHub {
+    owner = "grpc-ecosystem";
+    repo = "grpc-health-probe";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZMU3ajBm9b/SzwQZlDKqyU4pGjnoPSD9zdk5gvxuWw8=";
+  };
+  vendorHash = "sha256-c2RZ7ov/hMBI7QD1HnTLAmPWUdqOKt0Zo74QU9OdXBU=";
+
+  meta = {
+    description = "Command-line tool to perform health-checks for gRPC applications";
+    homepage = "https://github.com/grpc-ecosystem/grpc-health-probe";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ sebimarkgraf ];
+  };
+})
