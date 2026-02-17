From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steamfetch: init at 0.5.6
Date: Tue, 17 Feb 2026 21:46:53 +0000
Message-ID: <491518.patch.cb8a3b85f8ac@nixpkgs.nixlore.dev>
In-Reply-To: <491518@nixpkgs.nixlore.dev>
References: <491518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491518/commits/cb8a3b85f8accfc9a3aae5d8153eea0600a332a1
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steamfetch/package.nix | 40 ++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/st/steamfetch/package.nix

diff --git a/pkgs/by-name/st/steamfetch/package.nix b/pkgs/by-name/st/steamfetch/package.nix
new file mode 100644
index 000000000000..30587aa4c6fb
--- /dev/null
+++ b/pkgs/by-name/st/steamfetch/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+
+  pkg-config,
+  openssl,
+
+  cacert,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "steamfetch";
+  version = "0.5.6";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "unhappychoice";
+    repo = "steamfetch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-V4lMSmf7mnSt7yNEwjy277XuzT2eUZoEemNXlhVi1as=";
+  };
+
+  cargoHash = "sha256-c+TeAJARsFmnXOISLEmR1XR0FAdn6ttfLbbOIr5yn6c=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+
+  nativeCheckInputs = [ openssl ];
+  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+
+  meta = {
+    description = "Neofetch-like Steam stats grabber - display your profile in style";
+    homepage = "https://github.com/unhappychoice/steamfetch";
+    changelog = "https://github.com/unhappychoice/steamfetch/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.ryand56 ];
+    mainProgram = "steamfetch";
+  };
+})
