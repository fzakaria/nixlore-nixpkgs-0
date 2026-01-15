From: =?utf-8?q?Ren=C3=A9_Neumann?= <necoro@necoro.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olaris-server: drop package
Date: Thu, 15 Jan 2026 09:20:42 +0000
Message-ID: <480308.patch.e0764412af19@nixpkgs.nixlore.dev>
In-Reply-To: <480308@nixpkgs.nixlore.dev>
References: <480308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480308/commits/e0764412af197213234b1c97fe185e5791f8d358
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has failed to build since 2024.
---
 pkgs/by-name/ol/olaris-server/package.nix | 69 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 2 files changed, 1 insertion(+), 69 deletions(-)
 delete mode 100644 pkgs/by-name/ol/olaris-server/package.nix

diff --git a/pkgs/by-name/ol/olaris-server/package.nix b/pkgs/by-name/ol/olaris-server/package.nix
deleted file mode 100644
index 35965871e44c..000000000000
--- a/pkgs/by-name/ol/olaris-server/package.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  buildGoModule,
-  fetchFromGitLab,
-  fetchzip,
-  ffmpeg,
-  installShellFiles,
-  lib,
-  makeWrapper,
-}:
-
-buildGoModule rec {
-  pname = "olaris-server";
-  version = "unstable-2022-06-11";
-
-  src = fetchFromGitLab {
-    owner = "olaris";
-    repo = "olaris-server";
-    rev = "bdb2aeb1595c941210249164a97c12404c1ae0d8";
-    hash = "sha256-Uhnh6GC85ORKnfHeYNtbSA40osuscxXDF5/kXJrF2Cs=";
-  };
-
-  preBuild =
-    let
-      olaris-react = fetchzip {
-        url = "https://gitlab.com/api/v4/projects/olaris%2Folaris-react/jobs/artifacts/v${version}/download?job=build";
-        extension = "zip";
-        hash = "sha256-MkxBf/mGvtiOu0e79bMpd9Z/D0eOxhzPE+bKic//viM=";
-      };
-    in
-    ''
-      # cannot build olaris-react https://github.com/NixOS/nixpkgs/issues/203708
-      cp -r ${olaris-react} react/build
-      make generate
-    '';
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X gitlab.com/olaris/olaris-server/helpers.Version=${version}"
-  ];
-
-  vendorHash = "sha256-bw8zvDGFBci9bELsxAD0otpNocBnO8aAcgyohLZ3Mv0=";
-
-  nativeBuildInputs = [
-    installShellFiles
-    makeWrapper
-  ];
-
-  # integration tests require network access
-  doCheck = false;
-
-  postInstall = ''
-    installShellCompletion --cmd olaris-server \
-      --bash <($out/bin/olaris-server completion bash) \
-      --fish <($out/bin/olaris-server completion fish) \
-      --zsh <($out/bin/olaris-server completion zsh)
-      wrapProgram $out/bin/olaris-server --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
-  '';
-
-  meta = {
-    # Marked broken 2025-11-28 because it has failed on Hydra for at least one year.
-    broken = true;
-    description = "Media manager and transcoding server";
-    homepage = "https://gitlab.com/olaris/olaris-server";
-    changelog = "https://gitlab.com/olaris/olaris-server/-/releases/v${version}";
-    license = lib.licenses.gpl3Only;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 983b957f5d2c..624e16e31e0d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1254,6 +1254,7 @@ mapAliases {
   obliv-c = throw "obliv-c has been removed from Nixpkgs, as it has been unmaintained upstream for 4 years and does not build with supported GCC versions"; # Added 2025-08-18
   oclgrind = throw "oclgrind has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
   oil = throw "'oil' has been renamed to/replaced by 'oils-for-unix'"; # Converted to throw 2025-10-27
+  olaris-server = throw "'olaris-server' has been removed as it failed to build since 2024"; # Added 2026-01-15
   onevpl-intel-gpu = throw "'onevpl-intel-gpu' has been renamed to/replaced by 'vpl-gpu-rt'"; # Converted to throw 2025-10-27
   onlyoffice-bin = throw "'onlyoffice-bin' has been renamed to/replaced by 'onlyoffice-desktopeditors'"; # Converted to throw 2025-10-27
   onlyoffice-bin_latest = throw "'onlyoffice-bin_latest' has been renamed to/replaced by 'onlyoffice-bin'"; # Converted to throw 2025-10-27
