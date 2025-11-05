From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] freecad: force-disable legacy netgen
Date: Wed, 05 Nov 2025 21:01:29 +0000
Message-ID: <458943.patch.01876952bb9c@nixpkgs.nixlore.dev>
In-Reply-To: <458943@nixpkgs.nixlore.dev>
References: <458943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458943/commits/01876952bb9c95ef7c26da639999b50593966623
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freecad/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 6ba1b8b6530f..0ea4ed44cf04 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -164,6 +164,11 @@ freecad-utils.makeCustomizable (
       "--set COIN_GL_NO_CURRENT_CONTEXT_CHECK 1"
       "--prefix PATH : ${lib.makeBinPath externalTools}"
       "--prefix PYTHONPATH : ${python3Packages.makePythonPath pythonCoreDeps}"
+
+      # use new python netgen bindings instead of shelling to binary
+      "--add-flag '--set-config'"
+      "--add-flag UseLegacyNetgen"
+      "--add-flag 0"
     ];
 
     postFixup = ''
