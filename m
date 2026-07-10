From: "Ephemeral" <ephemeral.those316@slmails.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] charm-freeze: exclude test/input package
Date: Fri, 10 Jul 2026 15:46:37 +0000
Message-ID: <540415.patch.7a7b575b9c85@nixpkgs.nixlore.dev>
In-Reply-To: <540415@nixpkgs.nixlore.dev>
References: <540415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540415/commits/7a7b575b9c85290066afad00b399ac84c722cff8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prevent the test `input` binary from being added to $out/bin

(cherry picked from commit 4b6bedb169e578c89f73cbdf4d7a8cadf42d4733)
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
