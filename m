From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jj-starship: init at 0.7.0
Date: Tue, 03 Mar 2026 07:30:45 +0000
Message-ID: <496117.patch.2df6d513d118@nixpkgs.nixlore.dev>
In-Reply-To: <496117@nixpkgs.nixlore.dev>
References: <496117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496117/commits/2df6d513d1187d46fc77941b88ffc7dc235705df
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jj/jj-starship/package.nix | 54 +++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/jj/jj-starship/package.nix

diff --git a/pkgs/by-name/jj/jj-starship/package.nix b/pkgs/by-name/jj/jj-starship/package.nix
new file mode 100644
index 000000000000..950979726160
--- /dev/null
+++ b/pkgs/by-name/jj/jj-starship/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libgit2,
+  zlib,
+  apple-sdk,
+  libiconv,
+  versionCheckHook,
+  withGit ? true,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "jj-starship";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "dmmulroy";
+    repo = "jj-starship";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YfcFlJsPCRfqhN+3JUWE77c+eHIp5RAu2rq/JhSxCec=";
+  };
+
+  cargoHash = "sha256-XMz6b63raPkgmUzB6L3tOYPxTenytmGWOQrs+ikcSts=";
+
+  buildNoDefaultFeatures = !withGit;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    zlib
+  ]
+  ++ lib.optionals withGit [ libgit2 ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk
+    libiconv
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    changelog = "https://github.com/dmmulroy/jj-starship/releases/tag/${finalAttrs.src.tag}";
+    description = "Unified Starship prompt module for Git and Jujutsu repositories that is optimized for latency";
+    homepage = "https://github.com/dmmulroy/jj-starship";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "jj-starship";
+  };
+})
