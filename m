From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cryptolyzer: expose application; add mainProgram
Date: Wed, 17 Sep 2025 08:10:27 +0000
Message-ID: <443683.patch.cb4a14d95a85@nixpkgs.nixlore.dev>
In-Reply-To: <443683@nixpkgs.nixlore.dev>
References: <443683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443683/commits/cb4a14d95a857b746d931d5925a2c74dcd45fd70
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cryptolyzer/package.nix                 | 3 +++
 pkgs/development/python-modules/cryptolyzer/default.nix | 1 +
 2 files changed, 4 insertions(+)
 create mode 100644 pkgs/by-name/cr/cryptolyzer/package.nix

diff --git a/pkgs/by-name/cr/cryptolyzer/package.nix b/pkgs/by-name/cr/cryptolyzer/package.nix
new file mode 100644
index 000000000000..3fb3be4e0a7f
--- /dev/null
+++ b/pkgs/by-name/cr/cryptolyzer/package.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+
+python3Packages.toPythonApplication python3Packages.cryptolyzer
diff --git a/pkgs/development/python-modules/cryptolyzer/default.nix b/pkgs/development/python-modules/cryptolyzer/default.nix
index f9ae2daca9a8..9c5ad99d8aef 100644
--- a/pkgs/development/python-modules/cryptolyzer/default.nix
+++ b/pkgs/development/python-modules/cryptolyzer/default.nix
@@ -61,6 +61,7 @@ buildPythonPackage rec {
     homepage = "https://gitlab.com/coroner/cryptolyzer";
     changelog = "https://gitlab.com/coroner/cryptolyzer/-/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.mpl20;
+    mainProgram = "cryptolyze";
     maintainers = with lib.maintainers; [ kranzes ];
     teams = with lib.teams; [ ngi ];
   };
