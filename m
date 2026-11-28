From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qutebrowser: fix python path for userscripts (for structuredAttrs)
Date: Sat, 28 Nov 2026 17:16:37 +0000
Message-ID: <594644.patch.13368192ce37@nixpkgs.nixlore.dev>
In-Reply-To: <594644@nixpkgs.nixlore.dev>
References: <594644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594644/commits/13368192ce3785fa0883e4a7f4234764b9f04048
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildPythonApplication now defaults to __structuredAttrs=true, which
turns propagatedBuildInputs into a bash array, now requiring expansion.
Otherwise, userscripts fail to import their dependencies:

    qute-pass: ModuleNotFoundError: No module named 'idna'
    qute-bitwarden: ModuleNotFoundError: No module named 'tldextract'
    qute-keepassxc: ModuleNotFoundError: No module named 'nacl'

(cherry picked from commit ad80de254ca2edeea35caa090e25ca7f06a8b692)
---
 pkgs/by-name/qu/qutebrowser/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/qutebrowser/package.nix b/pkgs/by-name/qu/qutebrowser/package.nix
index eef51c059173..1a4cb4670049 100644
--- a/pkgs/by-name/qu/qutebrowser/package.nix
+++ b/pkgs/by-name/qu/qutebrowser/package.nix
@@ -124,7 +124,7 @@ python3.pkgs.buildPythonApplication {
 
   postInstall = ''
     # Patch python scripts
-    buildPythonPath "$out $propagatedBuildInputs"
+    buildPythonPath "$out ''${propagatedBuildInputs[*]}"
     scripts=$(grep -rl python "$out"/share/qutebrowser/{user,}scripts/)
     for i in $scripts; do
       patchPythonScript "$i"
