From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crlite: init at 1.0.45-unstable-2026-11-30
Date: Thu, 29 Oct 2026 17:17:53 +0000
Message-ID: <580602.patch.c57c42305570@nixpkgs.nixlore.dev>
In-Reply-To: <580602@nixpkgs.nixlore.dev>
References: <580602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580602/commits/c57c42305570ab3f7295feecc15ea94f4d6fe526
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crlite/package.nix | 52 ++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/cr/crlite/package.nix

diff --git a/pkgs/by-name/cr/crlite/package.nix b/pkgs/by-name/cr/crlite/package.nix
new file mode 100644
index 000000000000..7d0f2e48ca6b
--- /dev/null
+++ b/pkgs/by-name/cr/crlite/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "crlite";
+  version = "1.0.45-unstable-2026-11-30";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mozilla";
+    repo = "crlite";
+    # tag = "v${finalAttrs.version}";
+    rev = "eb3b488875466f47d57dce10bc7a5fe1cce297e3";
+    hash = "sha256-HwwKvFv9pTgfVup9HhIRumyUA9s7F632CpkN4cD+H/E=";
+  };
+
+  cargoHash = "sha256-6mKc2WzfOPpM78p2nwBYPHLkDXXaiDUNyu6s6rWestc=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/rust-create-cascade --help > /dev/null
+    $out/bin/rust-query-crlite   --help > /dev/null
+    $out/bin/transcode-clubcard  --help > /dev/null
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Tools for building and querying CRLite certificate revocation filters";
+    homepage = "https://github.com/mozilla/crlite";
+    changelog = "https://github.com/mozilla/crlite/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mpl20;
+    maintainers = [
+      lib.maintainers.skyesoss
+      lib.maintainers.cpu
+    ];
+  };
+})
