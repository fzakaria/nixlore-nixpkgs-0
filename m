From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] dotnetCorePackages.combinePackages: set DOTNET_HOST_PATH in wrappers
Date: Sat, 18 Apr 2026 16:21:56 +0000
Message-ID: <511181.patch.d823cfd5c7bf@nixpkgs.nixlore.dev>
In-Reply-To: <511181@nixpkgs.nixlore.dev>
References: <511181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511181/commits/d823cfd5c7bf70c55345a9abf027548b5f4a30d3
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9ec199bef9322f6216f3aadfc33d65a1fc84912b)
---
 .../compilers/dotnet/combine-packages.nix         | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/combine-packages.nix b/pkgs/development/compilers/dotnet/combine-packages.nix
index ef57378cda57..8fe4e1217fb3 100644
--- a/pkgs/development/compilers/dotnet/combine-packages.nix
+++ b/pkgs/development/compilers/dotnet/combine-packages.nix
@@ -38,11 +38,18 @@ mkWrapper "sdk" (
     postBuild = ''
       mkdir -p "$out"/bin "$out"/share/dotnet
       cp -R "${cli}"/nix-support "$out"/
-      cp "${cli}"/share/dotnet/dotnet $out/share/dotnet
-      ln -s "$out"/share/dotnet/dotnet "$out"/bin/dotnet
+      cp "${cli}"/share/dotnet/dotnet "$out"/share/dotnet
+      # dotnet won't run if it's renamed, so we can't wrap it in-place
+      makeWrapper "$out"/share/dotnet/dotnet "$out"/share/dotnet/.dotnet-wrapper \
+        --set-default DOTNET_HOST_PATH "$out"/share/dotnet/dotnet
+      # the wrapper itself can't be in $out/bin, because things follow symlinks
+      # to find DOTNET_ROOT
+      ln -s "$out"/share/dotnet/.dotnet-wrapper "$out"/bin/dotnet
       if [[ -e "${cli}"/share/dotnet/dnx ]]; then
-        cp "${cli}"/share/dotnet/dnx $out/share/dotnet
-        ln -s "$out"/share/dotnet/dnx "$out"/bin/dnx
+        cp "${cli}"/share/dotnet/dnx "$out"/share/dotnet
+        makeWrapper "$out"/share/dotnet/dnx "$out"/share/dotnet/.dnx-wrapper \
+          --set-default DOTNET_HOST_PATH "$out"/share/dotnet/dotnet
+        ln -s "$out"/share/dotnet/.dnx-wrapper "$out"/bin/dnx
       fi
     ''
     + lib.optionalString (cli ? man) ''
