From: "Ephemeral" <ephemeral.those316@slmails.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] charm-freeze: exclude test/input package
Date: Tue, 09 Jun 2026 15:42:29 +0000
Message-ID: <529984.patch.4b6bedb169e5@nixpkgs.nixlore.dev>
In-Reply-To: <529984@nixpkgs.nixlore.dev>
References: <529984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529984/commits/4b6bedb169e578c89f73cbdf4d7a8cadf42d4733
X-GitHub-Login: Nadim147c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prevent the test `input` binary from being added to $out/bin
---
 pkgs/by-name/ch/charm-freeze/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ch/charm-freeze/package.nix b/pkgs/by-name/ch/charm-freeze/package.nix
index 5ce7e0d1a319..e9ff10c34681 100644
--- a/pkgs/by-name/ch/charm-freeze/package.nix
+++ b/pkgs/by-name/ch/charm-freeze/package.nix
@@ -23,6 +23,8 @@ buildGoModule (finalAttrs: {
     "-X=main.Version=${finalAttrs.version}"
   ];
 
+  excludedPackages = [ "test/input" ];
+
   meta = {
     description = "Tool to generate images of code and terminal output";
     mainProgram = "freeze";
