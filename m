From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julius-go: init at 1.7.6
Date: Tue, 24 Nov 2026 14:26:14 +0000
Message-ID: <592589.patch.e6b7737c665b@nixpkgs.nixlore.dev>
In-Reply-To: <592589@nixpkgs.nixlore.dev>
References: <592589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592589/commits/e6b7737c665bc71a7d5ac9fa849f397728b1f8d8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool for LLM service identification

https://github.com/praetorian-inc/julius
---
 pkgs/by-name/ju/julius-go/package.nix | 36 +++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ju/julius-go/package.nix

diff --git a/pkgs/by-name/ju/julius-go/package.nix b/pkgs/by-name/ju/julius-go/package.nix
new file mode 100644
index 000000000000..69de9be2e19d
--- /dev/null
+++ b/pkgs/by-name/ju/julius-go/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "julius-go";
+  version = "1.7.6";
+
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+
+  src = fetchFromGitHub {
+    owner = "praetorian-inc";
+    repo = "julius";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uqpm5MBlPFHzYO4OtTkv3RisHi0GLow9i7+xPb1Z/Pc=";
+  };
+
+  vendorHash = "sha256-SQCt/bxG8/ejAkosNaJ3mYIpK0bHhSUo6n5BK10upQc=";
+
+  ldflags = [ "-s" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for LLM service identification";
+    homepage = "https://github.com/praetorian-inc/julius";
+    changelog = "https://github.com/praetorian-inc/julius/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "julius";
+  };
+})
