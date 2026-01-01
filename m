From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] abbreviate: drop
Date: Thu, 01 Jan 2026 22:17:05 +0000
Message-ID: <476061.patch.e244c368362a@nixpkgs.nixlore.dev>
In-Reply-To: <476061@nixpkgs.nixlore.dev>
References: <476061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476061/commits/e244c368362a49ec2290aa41d5f17b0f3e6e02d6
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/abbreviate/package.nix | 46 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 46 deletions(-)
 delete mode 100644 pkgs/by-name/ab/abbreviate/package.nix

diff --git a/pkgs/by-name/ab/abbreviate/package.nix b/pkgs/by-name/ab/abbreviate/package.nix
deleted file mode 100644
index cb9c397c1db4..000000000000
--- a/pkgs/by-name/ab/abbreviate/package.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-}:
-
-buildGoModule rec {
-  pname = "abbreviate";
-  version = "1.6.0";
-
-  src = fetchFromGitHub {
-    owner = "dnnrly";
-    repo = "abbreviate";
-    tag = "v${version}";
-    hash = "sha256-foGg+o+BbPsfpph+XHIfyPaknQD1N1rcZW58kgZ5HYM=";
-  };
-
-  vendorHash = "sha256-9z3M3FEjllNpae+5EcLVkF1rAtOQzUQGebJeU7QsmTA=";
-
-  nativeBuildInputs = [
-    installShellFiles
-  ];
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd abbreviate \
-      --bash <($out/bin/abbreviate completion bash) \
-      --fish <($out/bin/abbreviate completion fish) \
-      --zsh <($out/bin/abbreviate completion zsh)
-  '';
-
-  meta = {
-    description = "Shorten your strings using common abbreviations";
-    mainProgram = "abbreviate";
-    homepage = "https://github.com/dnnrly/abbreviate";
-    changelog = "https://github.com/dnnrly/abbreviate/releases/tag/${src.rev}";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6d60df3613c4..6b6c3e35b0be 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -267,6 +267,7 @@ mapAliases {
   _2048-cli-curses = throw "'_2048-cli-curses' has been removed due to archived upstream. Consider using '_2048-in-terminal' instead."; # Added 2025-06-07
   _2048-cli-terminal = throw "'_2048-cli-curses' has been removed due to archived upstream. Consider using '_2048-in-terminal' instead."; # Added 2025-06-07
   a4term = throw "'a4term' has been renamed to/replaced by 'a4'"; # Converted to throw 2025-10-27
+  abbreviate = throw "'abbreviate' has been removed, as it has been unmaintained upstream since July 2024"; # Added 2026-01-01
   abseil-cpp_202301 = throw "abseil-cpp_202301 has been removed as it was unused in tree"; # Added 2025-08-09
   abseil-cpp_202501 = throw "abseil-cpp_202501 has been removed as it was unused in tree"; # Added 2025-09-15
   adjustor = throw "adjustor has been removed as it part of the 'handheld-daemon' package"; # Added 2025-11-16
