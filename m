From: "Arik Grahl" <mail@arik-grahl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkdns: init at 0.7.1
Date: Tue, 16 Dec 2025 15:34:57 +0000
Message-ID: <471386.patch.dcbf6a3bcf98@nixpkgs.nixlore.dev>
In-Reply-To: <471386@nixpkgs.nixlore.dev>
References: <471386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471386/commits/dcbf6a3bcf98e2fd12dc38b82b31492f45ca4a2f
X-GitHub-Login: arikgrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pkdns/package.nix | 49 +++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/pk/pkdns/package.nix

diff --git a/pkgs/by-name/pk/pkdns/package.nix b/pkgs/by-name/pk/pkdns/package.nix
new file mode 100644
index 000000000000..f14d0fad1c96
--- /dev/null
+++ b/pkgs/by-name/pk/pkdns/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pkdns";
+  version = "0.7.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "pubky";
+    repo = "pkdns";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2bLOl4xDSoNwmGzaaGVmjlzifJjftRID5iSof4D/SfU=";
+  };
+
+  cargoHash = "sha256-sbJb+rdrabmbHsv9ijc/APvTtRrZHSrgAlSPzYrgLTc=";
+
+  # skip tests, which rely on an external network
+  checkFlags = [
+    "--skip=dns_over_https"
+    "--skip=external_ip"
+    "--skip=resolution::dns_socket"
+    "--skip=resolution::pkd::bootstrap_nodes"
+    "--skip=resolution::pkd::pkarr_resolver::tests::pkarr_invalid_packet1"
+    "--skip=resolution::pkd::pkarr_resolver::tests::query"
+    "--skip=resolution::pkd::query_matcher"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  meta = {
+    description = "DNS server resolving pkarr self-sovereign domains";
+    homepage = "https://github.com/pubky/pkdns";
+    license = [ lib.licenses.mit ];
+    maintainers = with lib.maintainers; [ arikgrahl ];
+    mainProgram = "pkdns";
+    platforms = lib.platforms.unix;
+  };
+})
