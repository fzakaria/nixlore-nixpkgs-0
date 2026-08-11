From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scalafmt: ensure installCheckPhase runs
Date: Tue, 11 Aug 2026 22:40:07 +0000
Message-ID: <551654.patch.e68b0f858d33@nixpkgs.nixlore.dev>
In-Reply-To: <551654@nixpkgs.nixlore.dev>
References: <551654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551654/commits/e68b0f858d33762fbdab9b42047010742f5c4c1c
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version check has been dead since e66d3c1d5627 ("scalafmt:
deprecate phases and use pname&version"), which renamed checkPhase to
installCheckPhase and dropped the doCheck = true that had been enabling
it, without adding the corresponding doInstallCheck = true. runPhase
gates each phase on its own flag, so the check has been silently skipped
ever since.

Restore it, so a version/outputHash drift from update.sh fails the build
instead of passing silently.
---
 pkgs/by-name/sc/scalafmt/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sc/scalafmt/package.nix b/pkgs/by-name/sc/scalafmt/package.nix
index 66cdf332ca46..41f8a7c6601f 100644
--- a/pkgs/by-name/sc/scalafmt/package.nix
+++ b/pkgs/by-name/sc/scalafmt/package.nix
@@ -43,8 +43,14 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  doInstallCheck = true;
+
   installCheckPhase = ''
+    runHook preInstallCheck
+
     $out/bin/${baseName} --version | grep -q "${version}"
+
+    runHook postInstallCheck
   '';
 
   passthru.updateScript = ./update.sh;
