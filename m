From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] appdaemon: relax uv-build
Date: Wed, 11 Nov 2026 09:43:41 +0000
Message-ID: <586645.patch.564cbbe25a82@nixpkgs.nixlore.dev>
In-Reply-To: <586645@nixpkgs.nixlore.dev>
References: <586645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586645/commits/564cbbe25a827812ff358fa3dee6e2ca75ea2a89
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/appdaemon/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ap/appdaemon/package.nix b/pkgs/by-name/ap/appdaemon/package.nix
index 2772437cc63c..9ba234a3f7b6 100644
--- a/pkgs/by-name/ap/appdaemon/package.nix
+++ b/pkgs/by-name/ap/appdaemon/package.nix
@@ -17,6 +17,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-GoKYaMCwfZ8tKsyrNDQN5OeptkAuct90ziXO9MxU2FA=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.26,<0.13.0" "uv_build"
+  '';
+
   nativeBuildInputs = [
     python3Packages.pyprojectVersionPatchHook
   ];
