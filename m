From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devin-desktop: mark as broken due to downloads being unavailable
Date: Tue, 24 Nov 2026 18:40:25 +0000
Message-ID: <592672.patch.15e5744b56e1@nixpkgs.nixlore.dev>
In-Reply-To: <592672@nixpkgs.nixlore.dev>
References: <592672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592672/commits/15e5744b56e110c558cd39ebe3bfbc61ef8fa48a
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They only offer the release du jour through the update endpoint
---
 pkgs/by-name/de/devin-desktop/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/de/devin-desktop/package.nix b/pkgs/by-name/de/devin-desktop/package.nix
index 4e6e289966d6..93058cd33402 100644
--- a/pkgs/by-name/de/devin-desktop/package.nix
+++ b/pkgs/by-name/de/devin-desktop/package.nix
@@ -56,6 +56,8 @@ in
       "x86_64-linux"
     ];
     sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+    # They have stopped offering older downloads (404 error). Support ticket sent.
+    broken = true;
   };
 }).overrideAttrs
   (oldAttrs: {
