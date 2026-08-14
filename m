From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] sbt: add an install check
Date: Fri, 14 Aug 2026 21:12:00 +0000
Message-ID: <552788.patch.ad200d888f86@nixpkgs.nixlore.dev>
In-Reply-To: <552788@nixpkgs.nixlore.dev>
References: <552788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552788/commits/ad200d888f862ea423c8bb8006476a96c0be9e81
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing verified the built sbt runs. --version --allow-empty needs neither
a project nor the network, so the runner can be exercised in the sandbox.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/sb/sbt/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/sb/sbt/package.nix b/pkgs/by-name/sb/sbt/package.nix
index c65ba7b47008..060d2d67ded1 100644
--- a/pkgs/by-name/sb/sbt/package.nix
+++ b/pkgs/by-name/sb/sbt/package.nix
@@ -69,6 +69,18 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    # --allow-empty because there is no project here, and the runner reports its
+    # own version without reaching the network.
+    export HOME="$TMPDIR"
+    $out/bin/sbt --version --allow-empty | grep -q "${finalAttrs.version}"
+
+    runHook postInstallCheck
+  '';
+
   meta = {
     homepage = "https://www.scala-sbt.org/";
     changelog = "https://github.com/sbt/sbt/releases/tag/v${finalAttrs.version}";
