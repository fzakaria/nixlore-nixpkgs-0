From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] detect-secrets: migrate to by-name
Date: Sat, 17 Oct 2026 11:36:51 +0000
Message-ID: <575218.patch.bb314ced3c6f@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/bb314ced3c6f60139af2a31b56aae8879d105a23
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/detect-secrets/package.nix | 1 +
 pkgs/top-level/all-packages.nix            | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/de/detect-secrets/package.nix

diff --git a/pkgs/by-name/de/detect-secrets/package.nix b/pkgs/by-name/de/detect-secrets/package.nix
new file mode 100644
index 000000000000..3b89a3b62225
--- /dev/null
+++ b/pkgs/by-name/de/detect-secrets/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.detect-secrets
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f72a624f532f..d03c9089ce38 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1238,8 +1238,6 @@ with pkgs;
 
   inherit (cue) writeCueValidator;
 
-  detect-secrets = with python3Packages; toPythonApplication detect-secrets;
-
   deterministic-host-uname = deterministic-uname.override {
     forPlatform = stdenv.targetPlatform; # offset by 1 so it works in nativeBuildInputs
   };
