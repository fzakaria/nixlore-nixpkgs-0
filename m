From: "pujawadare" <pujawadare@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: Do not remove bundled-python.
Date: Wed, 06 Aug 2025 11:30:36 +0000
Message-ID: <431428.patch.f10e3ec3536d@nixpkgs.nixlore.dev>
In-Reply-To: <431428@nixpkgs.nixlore.dev>
References: <431428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431428/commits/f10e3ec3536d0fded857b306c828b7205c4d95cb
X-GitHub-Login: pujawadare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/google-cloud-sdk/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
index 33a5e9a92dbb..23fa5ee2eec1 100644
--- a/pkgs/tools/admin/google-cloud-sdk/default.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/default.nix
@@ -87,9 +87,6 @@ stdenv.mkDerivation rec {
     runHook preInstall
 
     mkdir -p $out/google-cloud-sdk
-    if [ -d platform/bundledpythonunix ]; then
-      rm -r platform/bundledpythonunix
-    fi
     cp -R * .install $out/google-cloud-sdk/
 
     mkdir -p $out/google-cloud-sdk/lib/surface/{alpha,beta}
