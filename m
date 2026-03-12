From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kcl-kafka: init at 0.17.0
Date: Thu, 12 Mar 2026 07:31:14 +0000
Message-ID: <499167.patch.30b3103f30c2@nixpkgs.nixlore.dev>
In-Reply-To: <499167@nixpkgs.nixlore.dev>
References: <499167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499167/commits/30b3103f30c23f35ee3d6c924c7064cada6e8c61
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kcl-kafka/package.nix | 33 +++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/kc/kcl-kafka/package.nix

diff --git a/pkgs/by-name/kc/kcl-kafka/package.nix b/pkgs/by-name/kc/kcl-kafka/package.nix
new file mode 100644
index 000000000000..ed2e0ccf2b41
--- /dev/null
+++ b/pkgs/by-name/kc/kcl-kafka/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "kcl-kafka";
+  version = "0.17.0";
+
+  src = fetchFromGitHub {
+    owner = "twmb";
+    repo = "kcl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-P55k9PIUDtYMzgPHCQYQLNgprnC9MDUX6ZfgZhI9fC0=";
+  };
+
+  vendorHash = "sha256-o7iSFI0zRwjlE2MVqKSpPMowR4mD2zW6wez4sqNX4Cw=";
+
+  subPackages = [ "." ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "One stop shop to do anything with Apache Kafka";
+    homepage = "https://github.com/twmb/kcl";
+    changelog = "https://github.com/twmb/kcl/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ chillcicada ];
+    mainProgram = "kcl";
+  };
+})
