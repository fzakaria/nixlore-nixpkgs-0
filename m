From: "Daru" <mica.tui@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pasfmt: init at 0.7.0
Date: Tue, 11 Nov 2025 10:43:10 +0000
Message-ID: <460632.patch.626188fc3892@nixpkgs.nixlore.dev>
In-Reply-To: <460632@nixpkgs.nixlore.dev>
References: <460632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460632/commits/626188fc3892ecc85ace9c767eea52e7cf0308a9
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pasfmt/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/pa/pasfmt/package.nix

diff --git a/pkgs/by-name/pa/pasfmt/package.nix b/pkgs/by-name/pa/pasfmt/package.nix
new file mode 100644
index 000000000000..ce9b5bfe535d
--- /dev/null
+++ b/pkgs/by-name/pa/pasfmt/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pasfmt";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "integrated-application-development";
+    repo = "pasfmt";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-f8aXZdgiZJS/iIKgqisx97g/IRL5skstsb788QFffV4=";
+  };
+
+  cargoHash = "sha256-hSPFgf2G7JBFbnejuBwCdmt2xnLosu+OPO51UVt1QtA=";
+
+  meta = {
+    description = "Delphi/Pascal code formatter";
+    homepage = "https://github.com/integrated-application-development/pasfmt";
+    changelog = "https://github.com/integrated-application-development/pasfmt/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ daru-san ];
+    mainProgram = "pasfmt";
+  };
+})
