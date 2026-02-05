From: "salivala" <argosnothing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] noogle-search: init at 0.2.0
Date: Thu, 05 Feb 2026 14:56:10 +0000
Message-ID: <487263.patch.57201334cbd8@nixpkgs.nixlore.dev>
In-Reply-To: <487263@nixpkgs.nixlore.dev>
References: <487263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487263/commits/57201334cbd89e3b064c94f32e27935679c0143e
X-GitHub-Login: argosnothing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hash correction

Update pkgs/by-name/no/noogle-search/package.nix

Co-authored-by: Hythera <87016780+Hythera@users.noreply.github.com>

Update pkgs/by-name/no/noogle-search/package.nix

Co-authored-by: Hythera <87016780+Hythera@users.noreply.github.com>

added update-script

tweak to passthru position
---
 pkgs/by-name/no/noogle-search/package.nix | 55 +++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/no/noogle-search/package.nix

diff --git a/pkgs/by-name/no/noogle-search/package.nix b/pkgs/by-name/no/noogle-search/package.nix
new file mode 100644
index 000000000000..05191a1ed5ef
--- /dev/null
+++ b/pkgs/by-name/no/noogle-search/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  makeWrapper,
+  bat,
+  fzf,
+  xdg-utils,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "noogle-search";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "argosnothing";
+    repo = "noogle-search";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-js3jBZsyukleQW2BwggfYUvKCdS8pBTjD6ysWyMUtpI=";
+  };
+
+  cargoHash = "sha256-axqFE5ZEiVP8PzFTtW5mbyyYcR4q9g3LX/0i6y+cgy8=";
+
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/noogle-search \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          bat
+          fzf
+          xdg-utils
+        ]
+      }
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Search Noogle functions with fzf";
+    homepage = "https://github.com/argosnothing/noogle-search";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "noogle-search";
+    maintainers = with lib.maintainers; [ argos_nothing ];
+  };
+})
