From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] evil-winrm-py: relax pypsrp
Date: Thu, 19 Feb 2026 20:30:52 +0000
Message-ID: <492237.patch.a6dacfb99401@nixpkgs.nixlore.dev>
In-Reply-To: <492237@nixpkgs.nixlore.dev>
References: <492237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492237/commits/a6dacfb99401b78423659a7e9bc224f09f516c86
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evil-winrm-py/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ev/evil-winrm-py/package.nix b/pkgs/by-name/ev/evil-winrm-py/package.nix
index e5a9696b7b6c..2283ff4a7a90 100644
--- a/pkgs/by-name/ev/evil-winrm-py/package.nix
+++ b/pkgs/by-name/ev/evil-winrm-py/package.nix
@@ -20,6 +20,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-IACFPPlkgyJh78p6Jy740CQqcySkMTV/8VVPSRJKTPI=";
   };
 
+  pythonRelaxDeps = [ "pypsrp" ];
+
   # Removes the additional binary ewp
   postPatch = ''
     substituteInPlace setup.py \
