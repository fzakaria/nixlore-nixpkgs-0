From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] pyca: run phase hooks
Date: Fri, 17 Jul 2026 23:39:09 +0000
Message-ID: <543086.patch.5d4f29bbd9d2@nixpkgs.nixlore.dev>
In-Reply-To: <543086@nixpkgs.nixlore.dev>
References: <543086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543086/commits/5d4f29bbd9d203ecd4f0f54e047ac712b6240e2b
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyca/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/py/pyca/package.nix b/pkgs/by-name/py/pyca/package.nix
index 4269422c68ae..eb49de9056d9 100644
--- a/pkgs/by-name/py/pyca/package.nix
+++ b/pkgs/by-name/py/pyca/package.nix
@@ -41,8 +41,12 @@ let
     '';
 
     installPhase = ''
+      runHook preInstall
+
       mkdir -p $out/static
       cp -R pyca/ui/static/* $out/static/
+
+      runHook postInstall
     '';
   };
 
