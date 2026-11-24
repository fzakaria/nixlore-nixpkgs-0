From: "c4lliope" <code@assembled.app>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lemonade: remove maintainerless package
Date: Tue, 24 Nov 2026 00:01:19 +0000
Message-ID: <592331.patch.a28e0cfe4844@nixpkgs.nixlore.dev>
In-Reply-To: <592331@nixpkgs.nixlore.dev>
References: <592331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592331/commits/a28e0cfe4844663b6defab7b383883f1cdb07aeb
X-GitHub-Login: c4lliope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lemonade/package.nix | 37 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/by-name/le/lemonade/package.nix

diff --git a/pkgs/by-name/le/lemonade/package.nix b/pkgs/by-name/le/lemonade/package.nix
deleted file mode 100644
index 69cada15b627..000000000000
--- a/pkgs/by-name/le/lemonade/package.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  fetchpatch,
-}:
-
-buildGoModule {
-  pname = "lemonade";
-  version = "1.1.1-unstable-2021-06-18";
-
-  src = fetchFromGitHub {
-    owner = "lemonade-command";
-    repo = "lemonade";
-    rev = "97ad2f7d63cbe6c696af36a754d399b4be4553bc";
-    sha256 = "sha256-77ymkpO/0DE4+m8fnpXGdnLLFxWMnKu2zsqCpQ3wEPM=";
-  };
-
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/lemonade-command/lemonade/commit/2b292b0c9d8dc57f73c30a58b3f0f790a953b212.patch";
-      sha256 = "sha256-jUcOfsKu1IYa7arZuAvhuD0vw7JTmhzA/VLxOtAnbmI=";
-    })
-  ];
-
-  vendorHash = "sha256-wjQfTKVNmehu4aU5425gS0YWKj53dosVSTLgdu9KjKc=";
-
-  subPackages = [ "." ];
-
-  meta = {
-    description = "Remote utility tool that to copy, paste and open browsers over TCP";
-    homepage = "https://github.com/lemonade-command/lemonade/";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    mainProgram = "lemonade";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4b04fd63e042..fbf70db4365e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1439,6 +1439,7 @@ mapAliases {
   ledger-agent = throw "ledger-agent has been removed because upstream dropped Ledger support"; # Added 2026-03-11
   ledger-autosync = throw "ledger-autosync has been removed because ofxclient was dropped"; # Added 2026-08-14
   ledger_agent = throw "ledger-agent has been removed because upstream dropped Ledger support"; # Added 2026-03-11
+  lemonade = throw "'lemonade' has been removed as it is unmaintained upstream"; # Added 2026-11-23
   lepton = throw "'lepton' has been removed as it is archived upstream and has known vulnerabilities (CVE-2022-4104). Consider using 'lepton-jpeg-util' instead"; # Added 2026-06-29
   lesstif = throw "'lesstif' has been removed due to its being broken and unmaintained upstream. Consider using 'motif' instead."; # Added 2025-06-09
   lexical = throw "'lexical' has been removed because it was deprecated and archived upstream. Consider using 'beamPackages.expert' instead"; # Added 2026-02-24
