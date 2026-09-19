From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portwave: init at 0.19.3
Date: Sat, 19 Sep 2026 19:55:32 +0000
Message-ID: <565027.patch.4888d81a7f27@nixpkgs.nixlore.dev>
In-Reply-To: <565027@nixpkgs.nixlore.dev>
References: <565027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565027/commits/4888d81a7f27104234671240a3064d0b1b3a07c1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IPv4/IPv6 port scanner with adaptive concurrency

https://github.com/assassin-marcos/portwave
---
 pkgs/by-name/po/portwave/package.nix | 47 ++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/po/portwave/package.nix

diff --git a/pkgs/by-name/po/portwave/package.nix b/pkgs/by-name/po/portwave/package.nix
new file mode 100644
index 000000000000..dc97cbbd04fb
--- /dev/null
+++ b/pkgs/by-name/po/portwave/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "portwave";
+  version = "0.19.3";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "assassin-marcos";
+    repo = "portwave";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-N1/ryYMwlkwPfOZexZVFiR2Wr8w8zq6l9gKK4PLPJqU=";
+  };
+
+  cargoHash = "sha256-5UOsPswU+nyH5x3JDcyPgUbhIPxRzWzWyekwZboKdlE=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  env = {
+    OPENSSL_NO_VENDOR = true;
+  };
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "IPv4/IPv6 port scanner with adaptive concurrency";
+    homepage = "https://github.com/assassin-marcos/portwave";
+    changelog = "https://github.com/assassin-marcos/portwave/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "portwave";
+  };
+})
