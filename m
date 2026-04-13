From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sendspin-go: init at 1.1.0
Date: Mon, 13 Apr 2026 00:47:02 +0000
Message-ID: <509429.patch.35655ba41d19@nixpkgs.nixlore.dev>
In-Reply-To: <509429@nixpkgs.nixlore.dev>
References: <509429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509429/commits/35655ba41d19b066a4a456f20291a0657ae7c9b2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sendspin server and client

https://github.com/Sendspin/sendspin-go
---
 pkgs/by-name/se/sendspin-go/package.nix | 56 +++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/se/sendspin-go/package.nix

diff --git a/pkgs/by-name/se/sendspin-go/package.nix b/pkgs/by-name/se/sendspin-go/package.nix
new file mode 100644
index 000000000000..2f0ef02fbb91
--- /dev/null
+++ b/pkgs/by-name/se/sendspin-go/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  alsa-lib,
+  buildGoModule,
+  fetchFromGitHub,
+  ffmpeg,
+  libogg,
+  opus,
+  opusfile,
+  pkg-config,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "sendspin-go";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "Sendspin";
+    repo = "sendspin-go";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-37qTAjEgA6m9aYSt47z2jhnJwvI2Gk86bdPX+5m8hLw=";
+  };
+
+  __structuredAttrs = true;
+
+  vendorHash = "sha256-l1fHIkyZ513wroyB4Lsn76r+WzijG2ahKVid5ujkTyA=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    alsa-lib
+    libogg
+    opus
+    opusfile
+    ffmpeg
+  ];
+
+  env.CGO_LDFLAGS = "-lm";
+
+  ldflags = [ "-s" ];
+
+  preCheck = ''
+    # Tests require network features that are not available in the sandbox
+    substituteInPlace pkg/discovery/mdns_test.go \
+      --replace-fail "TestGetLocalIPs" "Skip_TestGetLocalIPs"
+  '';
+
+  meta = {
+    description = "Sendspin server and client";
+    homepage = "https://github.com/Sendspin/sendspin-go";
+    changelog = "https://github.com/Sendspin/sendspin-go/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "sendspin-go";
+  };
+})
