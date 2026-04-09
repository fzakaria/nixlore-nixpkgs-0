From: "kirkwood" <kirkwoodjoshua@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] enpass: fix updater script
Date: Thu, 09 Apr 2026 05:06:27 +0000
Message-ID: <508183.patch.89deb50e590e@nixpkgs.nixlore.dev>
In-Reply-To: <508183@nixpkgs.nixlore.dev>
References: <508183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508183/commits/89deb50e590e7e828720f9af1ac0afc0a386f576
X-GitHub-Login: infectiious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enpass/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/enpass/package.nix b/pkgs/by-name/en/enpass/package.nix
index 55b21ee2a309..f6d7fd5ca11f 100644
--- a/pkgs/by-name/en/enpass/package.nix
+++ b/pkgs/by-name/en/enpass/package.nix
@@ -139,12 +139,13 @@ let
       buildInputs = with python3Packages; [
         python
         requests
+        packaging
         pathlib2
         six
         attrs
       ];
       shellHook = ''
-        exec python $SCRIPT --target pkgs/tools/security/enpass/data.json --repo ${baseUrl}
+        exec python $SCRIPT --target pkgs/by-name/en/enpass/data.json --repo ${baseUrl}
       '';
 
     };
