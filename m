From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ArchiSteamFarm: add runHook to installPhase
Date: Wed, 27 Aug 2025 16:42:51 +0000
Message-ID: <437576.patch.f8892fee1aff@nixpkgs.nixlore.dev>
In-Reply-To: <437576@nixpkgs.nixlore.dev>
References: <437576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437576/commits/f8892fee1affeab31983e1d179bfaddd54c1e798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ArchiSteamFarm/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/misc/ArchiSteamFarm/default.nix b/pkgs/applications/misc/ArchiSteamFarm/default.nix
index 7609f3db64f5..4622ef53fbba 100644
--- a/pkgs/applications/misc/ArchiSteamFarm/default.nix
+++ b/pkgs/applications/misc/ArchiSteamFarm/default.nix
@@ -64,6 +64,8 @@ buildDotnetModule rec {
   doCheck = true;
 
   installPhase = ''
+    runHook preInstall
+
     dotnetProjectFiles=(ArchiSteamFarm)
 
     # A mutable path, with this directory tree must be set. By default, this would point at the nix store causing errors.
@@ -89,6 +91,8 @@ buildDotnetModule rec {
     wrapDotnetProgram $out/lib/ArchiSteamFarm/ArchiSteamFarm.dll $out/bin/ArchiSteamFarm
     substituteInPlace $out/bin/ArchiSteamFarm \
       --replace-fail "exec " "exec dotnet "
+
+    runHook postInstall
   '';
 
   passthru = {
