From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lexical: remove as archived upstream
Date: Tue, 24 Feb 2026 21:25:29 +0000
Message-ID: <493795.patch.542126d7564e@nixpkgs.nixlore.dev>
In-Reply-To: <493795@nixpkgs.nixlore.dev>
References: <493795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493795/commits/542126d7564e34c74ff4a1cb7f8797567af9436e
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lexical/package.nix | 63 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 63 deletions(-)
 delete mode 100644 pkgs/by-name/le/lexical/package.nix

diff --git a/pkgs/by-name/le/lexical/package.nix b/pkgs/by-name/le/lexical/package.nix
deleted file mode 100644
index fd386e4b87a6..000000000000
--- a/pkgs/by-name/le/lexical/package.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  beamPackages,
-  fetchFromGitHub,
-  nix-update-script,
-  versionCheckHook,
-}:
-
-beamPackages.mixRelease rec {
-  pname = "lexical";
-  version = "0.7.3";
-
-  src = fetchFromGitHub {
-    owner = "lexical-lsp";
-    repo = "lexical";
-    tag = "v${version}";
-    hash = "sha256-p8XSJBX1igwC+ssEJGD8wb/ZYaEgLGozlY8N6spo3cA=";
-  };
-
-  mixFodDeps = beamPackages.fetchMixDeps {
-    inherit pname version src;
-
-    hash = "sha256-g6BZGJ33oBDXmjbb/kBfPhart4En/iDlt4yQJYeuBzw=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    mix do compile --no-deps-check, package --path "$out"
-
-    runHook postInstall
-  '';
-
-  postInstall = ''
-    substituteInPlace "$out/bin/start_lexical.sh" \
-      --replace-fail 'elixir_command=' 'elixir_command="${beamPackages.elixir}/bin/"'
-
-    mv "$out/bin" "$out/libexec"
-    makeWrapper "$out/libexec/start_lexical.sh" "$out/bin/lexical" \
-      --set RELEASE_COOKIE lexical
-  '';
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  doInstallCheck = true;
-
-  __darwinAllowLocalNetworking = true;
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Next-generation elixir language server";
-    homepage = "https://github.com/lexical-lsp/lexical";
-    changelog = "https://github.com/lexical-lsp/lexical/releases/tag/v${version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
-    mainProgram = "lexical";
-    platforms = beamPackages.erlang.meta.platforms;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2dcc3d7f8f7b..4028c0e47000 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1005,6 +1005,7 @@ mapAliases {
   lazarus-qt = throw "'lazarus-qt' has been renamed to/replaced by 'lazarus-qt5'"; # Converted to throw 2025-10-27
   ledger_agent = throw "'ledger_agent' has been renamed to/replaced by 'ledger-agent'"; # Converted to throw 2025-10-27
   lesstif = throw "'lesstif' has been removed due to its being broken and unmaintained upstream. Consider using 'motif' instead."; # Added 2025-06-09
+  lexical = throw "'lexical' has been removed because it was deprecated and archived upstream. Consider using 'beamPackages.expert' instead"; # Added 2026-02-24
   lfs = throw "'lfs' has been renamed to/replaced by 'dysk'"; # Converted to throw 2025-10-27
   libAppleWM = libapplewm; # Added 2026-02-04
   libast = throw "'libast' has been removed due to lack of maintenance upstream."; # Added 2025-06-09
