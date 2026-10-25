From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httptap: limit platforms to Linux
Date: Sun, 25 Oct 2026 14:58:44 +0000
Message-ID: <578832.patch.8f19f02ff3b0@nixpkgs.nixlore.dev>
In-Reply-To: <578832@nixpkgs.nixlore.dev>
References: <578832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578832/commits/8f19f02ff3b098e502c9d5f5a49591d344183401
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_015HBu8nx6hF1s4JaR6hhLHk
---
 pkgs/by-name/ht/httptap/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ht/httptap/package.nix b/pkgs/by-name/ht/httptap/package.nix
index 8d8f15cd4c3e..9646879525da 100644
--- a/pkgs/by-name/ht/httptap/package.nix
+++ b/pkgs/by-name/ht/httptap/package.nix
@@ -32,5 +32,7 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jpetrucciani ];
     mainProgram = "httptap";
+    # `gvisor.dev/gvisor/pkg/rawfile` has no Go files for Darwin.
+    platforms = lib.platforms.linux;
   };
 })
