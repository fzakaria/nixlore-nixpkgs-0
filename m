From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxelar: init at 0.4.3
Date: Thu, 30 Apr 2026 13:47:16 +0000
Message-ID: <515073.patch.5caed2b481ca@nixpkgs.nixlore.dev>
In-Reply-To: <515073@nixpkgs.nixlore.dev>
References: <515073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515073/commits/5caed2b481ca77c48fae90d3aace4272b624e4be
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Programmable MITM proxy that intercepts HTTP/HTTPS traffic

https://github.com/emanuele-em/proxelar
---
 pkgs/by-name/pr/proxelar/package.nix | 40 ++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/pr/proxelar/package.nix

diff --git a/pkgs/by-name/pr/proxelar/package.nix b/pkgs/by-name/pr/proxelar/package.nix
new file mode 100644
index 000000000000..34950e77b77e
--- /dev/null
+++ b/pkgs/by-name/pr/proxelar/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  openssl,
+  pkg-config,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "proxelar";
+  version = "0.4.3";
+
+  src = fetchFromGitHub {
+    owner = "emanuele-em";
+    repo = "proxelar";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PQRGn03chv+x3AO0yyxkXDmrCHVDP9vjaVUwMRMxpYE=";
+  };
+
+  cargoHash = "sha256-1cPkzDIF4bcESbEOATYM2fd7FenV5dkrrYsZIoCML7Q=";
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  env = {
+    OPENSSL_NO_VENDOR = true;
+  };
+
+  meta = {
+    description = "Programmable MITM proxy that intercepts HTTP/HTTPS traffic";
+    homepage = "https://github.com/emanuele-em/proxelar";
+    changelog = "https://github.com/emanuele-em/proxelar/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "proxelar";
+  };
+})
