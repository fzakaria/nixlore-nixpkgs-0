From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caddy: Enable checkPhase
Date: Fri, 26 Sep 2025 12:27:27 +0000
Message-ID: <446336.patch.70007a22280c@nixpkgs.nixlore.dev>
In-Reply-To: <446336@nixpkgs.nixlore.dev>
References: <446336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446336/commits/70007a22280ceb507136cc1f062f28b213098acc
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caddy/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
index 24e2ee0d798b..021d03c96ca1 100644
--- a/pkgs/by-name/ca/caddy/package.nix
+++ b/pkgs/by-name/ca/caddy/package.nix
@@ -8,6 +8,7 @@
   testers,
   installShellFiles,
   stdenv,
+  writableTmpDirAsHomeHook,
 }:
 let
   version = "2.10.2";
@@ -31,8 +32,6 @@ buildGo125Module {
 
   vendorHash = "sha256-wjcmWKVmLBAybILUi8tKEDnFbhtybf042ODH7jEq6r8=";
 
-  subPackages = [ "cmd/caddy" ];
-
   ldflags = [
     "-s"
     "-w"
@@ -48,6 +47,10 @@ buildGo125Module {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  __darwinAllowLocalNetworking = true;
+
   postInstall = ''
     install -Dm644 ${dist}/init/caddy.service ${dist}/init/caddy-api.service -t $out/lib/systemd/system
 
