From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/26] fixup! funkwhale: 2.0.17 -> 2.0.18
Date: Tue, 21 Apr 2026 10:18:16 +0000
Message-ID: <512046.patch.5e5dbc2364e1@nixpkgs.nixlore.dev>
In-Reply-To: <512046@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046/commits/5e5dbc2364e1df5859f08208541b7bba0d4d58ed
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/funkwhale/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fu/funkwhale/package.nix b/pkgs/by-name/fu/funkwhale/package.nix
index 64bbb92c783b..edba199795b3 100644
--- a/pkgs/by-name/fu/funkwhale/package.nix
+++ b/pkgs/by-name/fu/funkwhale/package.nix
@@ -204,6 +204,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   passthru = {
     python = python3;
+    # prevents additional rebuild of package when toPythonModule is used in the NixOS module
+    pythonModule = python3;
     tests = {
       inherit (nixosTests) funkwhale;
     };
