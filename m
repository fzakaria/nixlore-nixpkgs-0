From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] knossosnet: fix chmod for appimages
Date: Thu, 05 Nov 2026 04:00:06 +0000
Message-ID: <583452.patch.41fac90822cf@nixpkgs.nixlore.dev>
In-Reply-To: <583452@nixpkgs.nixlore.dev>
References: <583452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583452/commits/41fac90822cfe4875cf553a96f2bbc7a7daedbae
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knossosnet/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/kn/knossosnet/package.nix b/pkgs/by-name/kn/knossosnet/package.nix
index f4fcfab8a874..438f6dde8bda 100644
--- a/pkgs/by-name/kn/knossosnet/package.nix
+++ b/pkgs/by-name/kn/knossosnet/package.nix
@@ -1,5 +1,7 @@
 {
   buildDotnetModule,
+  bash,
+  coreutils,
   fetchFromGitHub,
   lib,
   openal,
@@ -25,6 +27,13 @@ buildDotnetModule (finalAttrs: {
 
   patches = [ ./dotnet-8-upgrade.patch ];
 
+  postPatch = ''
+    substituteInPlace Knossos.NET/Classes/KnUtils.cs \
+      --replace-fail "\"/bin/bash\"" "\"${lib.getExe bash}\"" \
+      --replace-fail "\"chmod -R " "\"${lib.getExe' coreutils "chmod"} -R " \
+      --replace-fail "\"chmod {permissions}" "\"${lib.getExe' coreutils "chmod"} {permissions}"
+  '';
+
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
   projectFile = "Knossos.NET/Knossos.NET.csproj";
   nugetDeps = ./deps.json;
