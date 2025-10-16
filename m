From: "Connor" <cspear1994@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] Change wrapper per suggestions
Date: Thu, 16 Oct 2025 01:24:50 +0000
Message-ID: <452440.patch.bbee4477769b@nixpkgs.nixlore.dev>
In-Reply-To: <452440@nixpkgs.nixlore.dev>
References: <452440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452440/commits/bbee4477769b7d9cf6e92c0769e5831f201a1f33
X-GitHub-Login: cspeardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vintagestory-server/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/vi/vintagestory-server/package.nix b/pkgs/by-name/vi/vintagestory-server/package.nix
index ed6d119d5791..db4cce204be9 100644
--- a/pkgs/by-name/vi/vintagestory-server/package.nix
+++ b/pkgs/by-name/vi/vintagestory-server/package.nix
@@ -33,12 +33,8 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin
     cp -r * $out/
 
-    makeWrapper '${lib.getExe dotnet-runtime_8}' "$out/bin/vintagestory-server" --append-flags "$out/VintagestoryServer.dll"
-
-    chmod +x $out/bin/vintagestory-server
-
-    wrapProgram $out/bin/vintagestory-server \
-      --prefix PATH : ${lib.makeBinPath [ dotnet-runtime_8 ]}
+    makeWrapper '${lib.getExe dotnet-runtime_8}' "$out/bin/vintagestory-server" \
+      --append-flags "$out/VintagestoryServer.dll"
 
     runHook postInstall
   '';
