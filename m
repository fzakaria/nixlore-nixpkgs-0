From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labctl: limit platforms to Linux
Date: Sun, 25 Oct 2026 14:58:46 +0000
Message-ID: <578833.patch.a8a05577594c@nixpkgs.nixlore.dev>
In-Reply-To: <578833@nixpkgs.nixlore.dev>
References: <578833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578833/commits/a8a05577594c47df08dfa2f9cda9cbbdaaf15bd0
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_015HBu8nx6hF1s4JaR6hhLHk
---
 pkgs/by-name/la/labctl/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/la/labctl/package.nix b/pkgs/by-name/la/labctl/package.nix
index eef61898386a..ad2ed1094663 100644
--- a/pkgs/by-name/la/labctl/package.nix
+++ b/pkgs/by-name/la/labctl/package.nix
@@ -40,5 +40,7 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = [ ];
     mainProgram = "labctl";
+    # `github.com/containernetworking/plugins/pkg/ns` has no Go files for Darwin.
+    platforms = lib.platforms.linux;
   };
 })
