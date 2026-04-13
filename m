From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spire-tpm-plugin: init at 1.11.1
Date: Mon, 13 Apr 2026 11:38:09 +0000
Message-ID: <509533.patch.a958c920524e@nixpkgs.nixlore.dev>
In-Reply-To: <509533@nixpkgs.nixlore.dev>
References: <509533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509533/commits/a958c920524e4301653beaefef33b91883202a3b
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spire-tpm-plugin/package.nix | 45 ++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/sp/spire-tpm-plugin/package.nix

diff --git a/pkgs/by-name/sp/spire-tpm-plugin/package.nix b/pkgs/by-name/sp/spire-tpm-plugin/package.nix
new file mode 100644
index 000000000000..299bae4d1d00
--- /dev/null
+++ b/pkgs/by-name/sp/spire-tpm-plugin/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  openssl,
+  tpm2-tools,
+  xxd,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "spire-tpm-plugin";
+  version = "1.11.1";
+
+  src = fetchFromGitHub {
+    owner = "spiffe";
+    repo = "spire-tpm-plugin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6hy1aQg0tS2wxOZRbZLv82HQEufVmW/a5L6Da+bNeHU=";
+  };
+
+  proxyVendor = true;
+  vendorHash = "sha256-cENDkx/iz6H/AhAO1lKypHhOFz+F3gC3bMg8Jw7eeo0=";
+
+  ldflags = [ "-s" ];
+
+  buildInputs = [ openssl ];
+
+  nativeCheckInputs = [
+    openssl.bin
+    tpm2-tools
+    xxd
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Provides agent and server plugins for SPIRE to allow TPM 2-based node attestation";
+    homepage = "https://github.com/spiffe/spire-tpm-plugin";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ arianvp ];
+  };
+})
