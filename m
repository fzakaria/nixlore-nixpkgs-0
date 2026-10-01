From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-credential-nostr: init at 0.1.0-unstable-2026-10-03
Date: Thu, 01 Oct 2026 20:47:26 +0000
Message-ID: <569173.patch.9e87a38614c3@nixpkgs.nixlore.dev>
In-Reply-To: <569173@nixpkgs.nixlore.dev>
References: <569173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569173/commits/9e87a38614c3838aae9239e6cb6e52ced0579099
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: kleinbem <martin.kleinberger@gmail.com>
---
 .../gi/git-credential-nostr/package.nix       | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-credential-nostr/package.nix

diff --git a/pkgs/by-name/gi/git-credential-nostr/package.nix b/pkgs/by-name/gi/git-credential-nostr/package.nix
new file mode 100644
index 000000000000..25fe639dbaab
--- /dev/null
+++ b/pkgs/by-name/gi/git-credential-nostr/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  git,
+  makeWrapper,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "git-credential-nostr";
+  version = "0.1.0-unstable-2026-10-03";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "block";
+    repo = "buzz";
+    rev = "e982f70fba29cdaa9a8378f118a0e498537bd8db";
+    hash = "sha256-P64V50KiTBwDmsEZDpF+MDWztpqog+SI6s5wL+b6YtI=";
+  };
+
+  cargoHash = "sha256-9EwiWYHgvjt2l8q/QhgTU9LzNVevS1jwoQA4pZG+GAA=";
+
+  nativeBuildInputs = [ makeWrapper ];
+  nativeCheckInputs = [ git ];
+
+  cargoBuildFlags = [ "--package=git-credential-nostr" ];
+  cargoTestFlags = [ "--package=git-credential-nostr" ];
+
+  preBuild = ''
+    # Remap transient Nix build paths for reproducible output.
+    export RUSTFLAGS="--remap-path-prefix=$NIX_BUILD_TOP=/build ''${RUSTFLAGS:-}"
+    export NIX_CFLAGS_COMPILE="-ffile-prefix-map=$NIX_BUILD_TOP=/build ''${NIX_CFLAGS_COMPILE:-}"
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/git-credential-nostr \
+      --prefix PATH : ${lib.makeBinPath [ git ]}
+  '';
+
+  meta = {
+    description = "Git credential helper producing NIP-98 authentication headers for Nostr git repositories";
+    homepage = "https://github.com/block/buzz";
+    license = lib.licenses.asl20;
+    mainProgram = "git-credential-nostr";
+    maintainers = with lib.maintainers; [ kleinbem ];
+  };
+}
