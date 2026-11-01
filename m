From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] canaille: mark as broken
Date: Sun, 01 Nov 2026 21:32:47 +0000
Message-ID: <581947.patch.76aedfc2953e@nixpkgs.nixlore.dev>
In-Reply-To: <581947@nixpkgs.nixlore.dev>
References: <581947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581947/commits/76aedfc2953ea2130879e4fbe7899467e5d8aa62
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/canaille/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ca/canaille/package.nix b/pkgs/by-name/ca/canaille/package.nix
index 15384a51d5ad..e335fe825495 100644
--- a/pkgs/by-name/ca/canaille/package.nix
+++ b/pkgs/by-name/ca/canaille/package.nix
@@ -177,6 +177,11 @@ python.pkgs.buildPythonApplication rec {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ erictapen ];
     mainProgram = "canaille";
+    problems.broken.message = ''
+      Canaille 0.2.7 is incompatible with authlib 1.9.1 (which was backported
+      for security reasons), but we can't update Canaille either since it
+      would require backporting too many changes to python3Packages.
+    '';
   };
 
 }
