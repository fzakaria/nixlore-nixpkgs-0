From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plistwatch: exclude `plait`
Date: Sun, 25 Oct 2026 14:59:03 +0000
Message-ID: <578839.patch.9fd8983055fa@nixpkgs.nixlore.dev>
In-Reply-To: <578839@nixpkgs.nixlore.dev>
References: <578839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578839/commits/9fd8983055faf0aee9dc6cb197432a4475ce39ad
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_015HBu8nx6hF1s4JaR6hhLHk
---
 pkgs/by-name/pl/plistwatch/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pl/plistwatch/package.nix b/pkgs/by-name/pl/plistwatch/package.nix
index cf378643524e..884ad939d842 100644
--- a/pkgs/by-name/pl/plistwatch/package.nix
+++ b/pkgs/by-name/pl/plistwatch/package.nix
@@ -17,6 +17,9 @@ buildGoModule {
 
   vendorHash = "sha256-Layg1axFN86OFgxEyNFtIlm6Jtx317jZb/KH6IjJ8e4=";
 
+  # `plait` is for `GOOS=js` only.
+  excludedPackages = [ "plait" ];
+
   #add missing dependencies and hashes
   patches = [ ./go-modules.patch ];
 
