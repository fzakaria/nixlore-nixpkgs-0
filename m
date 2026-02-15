From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] gambit-chess: drop
Date: Sun, 15 Feb 2026 21:22:38 +0000
Message-ID: <490832.patch.f6806a03968b@nixpkgs.nixlore.dev>
In-Reply-To: <490832@nixpkgs.nixlore.dev>
References: <490832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490832/commits/f6806a03968ba59635c6f69e1ef4969911882a22
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gambit-chess/package.nix | 57 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 57 deletions(-)
 delete mode 100644 pkgs/by-name/ga/gambit-chess/package.nix

diff --git a/pkgs/by-name/ga/gambit-chess/package.nix b/pkgs/by-name/ga/gambit-chess/package.nix
deleted file mode 100644
index e6e47142a615..000000000000
--- a/pkgs/by-name/ga/gambit-chess/package.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-  testers,
-  gambit-chess,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "gambit";
-  version = "0.1.0";
-
-  src = fetchFromGitHub {
-    owner = "maaslalani";
-    repo = "gambit";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-RLbD9JK1yJn30WWg7KWDjJoj4WXIoy3Kb8t2F8rFPuk=";
-  };
-
-  vendorHash = "sha256-d9fPlv+ZAzQA42I61B5JEzfYpfJc9vWBcLYTX/s5dhs=";
-
-  nativeBuildInputs = [
-    installShellFiles
-  ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X=main.Version=v${finalAttrs.version}"
-    "-X=main.CommitSHA=${finalAttrs.src.rev}"
-  ];
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd gambit \
-      --bash <($out/bin/gambit completion bash) \
-      --fish <($out/bin/gambit completion fish) \
-      --zsh <($out/bin/gambit completion zsh)
-  '';
-
-  passthru.tests = {
-    version = testers.testVersion {
-      package = gambit-chess;
-      version = "v${finalAttrs.version}";
-    };
-  };
-
-  meta = {
-    description = "Play chess in your terminal";
-    mainProgram = "gambit";
-    homepage = "https://github.com/maaslalani/gambit";
-    changelog = "https://github.com/maaslalani/gambit/releases/tag/${finalAttrs.src.rev}";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e048b8ad382d..2dc704cd0e28 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -828,6 +828,7 @@ mapAliases {
   fzf-zsh = throw "'fzf-zsh' has been removed because it was superseed by its builtin equivalent and archived upstream."; # Added 2026-01-17
   g4music = throw "'g4music' has been renamed to/replaced by 'gapless'"; # Converted to throw 2025-10-27
   galene-stt = throw "'galene-stt' has been removed as it is unmaintained and broken"; # Added 2026-01-27
+  gambit-chess = throw "'gambit-chess' has been removed as it has been unmaintained upstream since November 2023"; # Added 2026-02-15
   gamecube-tools = throw "gamecube-tools was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
   gandi-cli = throw "'gandi-cli' has been removed as it is unmaintained upstream"; # Added 2026-01-11
   garage_0_8 = throw "'garage_0_8' has been removed as it is unmaintained upstream"; # Added 2025-06-23
