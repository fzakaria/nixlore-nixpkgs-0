From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snitch: init at 0.1.9
Date: Mon, 02 Mar 2026 10:03:47 +0000
Message-ID: <495775.patch.8cf45d584e49@nixpkgs.nixlore.dev>
In-Reply-To: <495775@nixpkgs.nixlore.dev>
References: <495775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495775/commits/8cf45d584e499fb2d2f0431d7fbf21b0b8e38682
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 02be8e4bd6d659b4f6da48f3fd9809d82ac7ccae)
---
 pkgs/by-name/sn/snitch/package.nix | 49 ++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/sn/snitch/package.nix

diff --git a/pkgs/by-name/sn/snitch/package.nix b/pkgs/by-name/sn/snitch/package.nix
new file mode 100644
index 000000000000..c8d44fbe9044
--- /dev/null
+++ b/pkgs/by-name/sn/snitch/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  apple-sdk_15,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "snitch";
+  version = "0.1.9";
+
+  src = fetchFromGitHub {
+    owner = "karol-broda";
+    repo = "snitch";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-/0MYXKBat+OumuXnS8XSiMslNHUopVDFO4RdYGECfI8=";
+  };
+
+  vendorHash = "sha256-fX3wOqeOgjH7AuWGxPQxJ+wbhp240CW8tiF4rVUUDzk=";
+
+  # these below settings (env, buildInputs, ldflags) copied from
+  # https://github.com/karol-broda/snitch/blob/master/flake.nix
+
+  env = {
+    # darwin requires cgo for libproc, linux uses pure go with /proc
+    CGO_ENABLED = if stdenv.hostPlatform.isDarwin then 1 else 0;
+  };
+
+  # darwin: use macOS 15 SDK for SecTrustCopyCertificateChain (Go 1.25 crypto/x509)
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X snitch/cmd.Version=${finalAttrs.version}"
+    "-X snitch/cmd.Commit=v${finalAttrs.version}"
+    "-X snitch/cmd.Date=1970-01-01"
+  ];
+
+  meta = {
+    description = "friendlier ss / netstat for humans";
+    homepage = "https://github.com/karol-broda/snitch";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.DieracDelta ];
+    platforms = lib.platforms.unix;
+    mainProgram = "snitch";
+  };
+})
