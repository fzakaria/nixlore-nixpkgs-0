From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnetCorePackages.combinePackages: fix runtime discovery with SDK 10+
Date: Thu, 12 Mar 2026 03:01:14 +0000
Message-ID: <499131.patch.4a306e87068d@nixpkgs.nixlore.dev>
In-Reply-To: <499131@nixpkgs.nixlore.dev>
References: <499131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499131/commits/4a306e87068d26a8a18446da287827c394098fd8
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SDK 10 finds the muxer by resolving symlinks and walking up from
sdk/<version>/. In a buildEnv, those symlinks point back to the
individual SDK store paths, so only one runtime version is visible.

Copy through symlinks (cp -Lr) in combinePackages' postBuild, same
as combineSdk already did. Remove the now-redundant copy from
combineSdk.

Fixes #464575
---
 pkgs/development/compilers/dotnet/combine-packages.nix | 7 +++++++
 pkgs/development/compilers/dotnet/default.nix          | 7 -------
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/combine-packages.nix b/pkgs/development/compilers/dotnet/combine-packages.nix
index 1b08615b56e8..f11d4ffa2266 100644
--- a/pkgs/development/compilers/dotnet/combine-packages.nix
+++ b/pkgs/development/compilers/dotnet/combine-packages.nix
@@ -36,6 +36,13 @@ mkWrapper "sdk" (
     ignoreCollisions = true;
     nativeBuildInputs = [ makeWrapper ];
     postBuild = ''
+      # resolve symlinks so DOTNET_ROOT is self-contained
+      # .NET SDK 10+ resolves symlinks when finding the muxer, bypassing
+      # the combined directory and finding only a single runtime version
+      mv "$out"/share/dotnet{,~}
+      cp -Lr "$out"/share/dotnet{~,}
+      rm -r "$out"/share/dotnet~
+
       mkdir -p "$out"/share/dotnet
       cp "${cli}"/share/dotnet/dotnet $out/share/dotnet
       cp -R "${cli}"/nix-support "$out"/
diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
index 00cd79f56c67..46c20dd14b1a 100644
--- a/pkgs/development/compilers/dotnet/default.nix
+++ b/pkgs/development/compilers/dotnet/default.nix
@@ -120,13 +120,6 @@ let
             ]).unwrapped.overrideAttrs
               (old: {
                 name = fallback.unwrapped.name;
-                # resolve symlinks so DOTNET_ROOT is self-contained
-                postBuild = ''
-                  mv "$out"/share/dotnet{,~}
-                  cp -Lr "$out"/share/dotnet{~,}
-                  rm -r "$out"/share/dotnet~
-                ''
-                + old.postBuild;
                 passthru = old.passthru // {
                   inherit (base)
                     runtime
