From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretix: mark vulnerable to CVE-2026-127174
Date: Wed, 18 Nov 2026 23:31:24 +0000
Message-ID: <590155.patch.3e7efb1c86b5@nixpkgs.nixlore.dev>
In-Reply-To: <590155@nixpkgs.nixlore.dev>
References: <590155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590155/commits/3e7efb1c86b5eafddcd99871fcf03fe3391621cc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried applying the patch from 2026.7.5, but it doesn't apply cleanly and
I'm not sure I can resolve this in a reasonable amount of time.

Given that you already need privileges to exploit this issue I'm marking
it as WONTFIX.

https://github.com/advisories/GHSA-cvm5-63v7-9qvf
---
 pkgs/by-name/pr/pretix/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index a5f8e91fc58a..f50f553fb5f7 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -386,5 +386,8 @@ python.pkgs.buildPythonApplication rec {
     maintainers = with lib.maintainers; [ hexa ];
     mainProgram = "pretix-manage";
     platforms = lib.platforms.linux;
+    knownVulnerabilities = [
+      "CVE-2026-127174: https://github.com/advisories/GHSA-cvm5-63v7-9qvf"
+    ];
   };
 }
