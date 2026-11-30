From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dq: modernize
Date: Mon, 30 Nov 2026 02:15:00 +0000
Message-ID: <595329.patch.82d656f2c254@nixpkgs.nixlore.dev>
In-Reply-To: <595329@nixpkgs.nixlore.dev>
References: <595329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595329/commits/82d656f2c2548d340387dd0d78a4ad17403b1925
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/dq/dq/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dq/dq/package.nix b/pkgs/by-name/dq/dq/package.nix
index cc994b790809..4539f753d25c 100644
--- a/pkgs/by-name/dq/dq/package.nix
+++ b/pkgs/by-name/dq/dq/package.nix
@@ -9,6 +9,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "dq";
   version = "20260601";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "janmojzis";
     repo = "dq";
@@ -21,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    install -Dm755 dq dqcache dqcache-makekey dqcache-start -t $out/bin
+    installBin dq dqcache dqcache-makekey dqcache-start
     installManPage man/*
 
     runHook postInstall
