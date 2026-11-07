From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mail-parser: relax hatchling
Date: Sat, 07 Nov 2026 17:43:23 +0000
Message-ID: <584600.patch.f36803b788bf@nixpkgs.nixlore.dev>
In-Reply-To: <584600@nixpkgs.nixlore.dev>
References: <584600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584600/commits/f36803b788bf17cafba8a8465e3efca0c62d3adb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mail-parser/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/mail-parser/default.nix b/pkgs/development/python-modules/mail-parser/default.nix
index e92bed28dedc..afeae7cecf45 100644
--- a/pkgs/development/python-modules/mail-parser/default.nix
+++ b/pkgs/development/python-modules/mail-parser/default.nix
@@ -23,6 +23,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-eiLnNTkBanoJkBthOLsblL0VEWNUKtGV1c2obMuUXJA=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "hatchling>=1.27,<1.32" "hatchling"
+  '';
+
   build-system = [ hatchling ];
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
