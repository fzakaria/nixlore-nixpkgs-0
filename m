From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] pacu: mark for removal
Date: Thu, 05 Nov 2026 11:39:22 +0000
Message-ID: <583585.patch.7b55fb369fa3@nixpkgs.nixlore.dev>
In-Reply-To: <583585@nixpkgs.nixlore.dev>
References: <583585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583585/commits/7b55fb369fa3398ff37cf898311c3a3f4da59f56
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It imports awscli at runtime, which is scheduled for removal.
---
 pkgs/by-name/pa/pacu/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pa/pacu/package.nix b/pkgs/by-name/pa/pacu/package.nix
index 2d924bf753ae..fdb3003f0294 100644
--- a/pkgs/by-name/pa/pacu/package.nix
+++ b/pkgs/by-name/pa/pacu/package.nix
@@ -77,5 +77,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "pacu";
+    problems.removal = {
+      message = "pacu depends on AWS CLI v1 (`awscli`), which is deprecated and will be removed from Nixpkgs 27.05.";
+      urls = [ "https://github.com/RhinoSecurityLabs/pacu/issues/446" ];
+    };
   };
 })
