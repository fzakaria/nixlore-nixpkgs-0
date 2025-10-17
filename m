From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zeyple: add missing pre/post hooks
Date: Fri, 17 Oct 2025 18:44:43 +0000
Message-ID: <453011.patch.0f58a0e06dac@nixpkgs.nixlore.dev>
In-Reply-To: <453011@nixpkgs.nixlore.dev>
References: <453011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453011/commits/0f58a0e06dac78ffd3813af83b8e8d4b1aaf8bc5
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeyple/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ze/zeyple/package.nix b/pkgs/by-name/ze/zeyple/package.nix
index 7bf788f6ea8d..7e72eae1652e 100644
--- a/pkgs/by-name/ze/zeyple/package.nix
+++ b/pkgs/by-name/ze/zeyple/package.nix
@@ -19,7 +19,11 @@ python3Packages.buildPythonApplication {
 
   propagatedBuildInputs = [ python3Packages.gpgme ];
   installPhase = ''
+    runHook preInstall
+
     install -Dm755 $src/zeyple/zeyple.py $out/bin/zeyple
+
+    runHook postInstall
   '';
 
   meta = with lib; {
