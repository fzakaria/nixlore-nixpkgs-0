From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] pacu: mark for removal
Date: Tue, 01 Dec 2026 05:40:29 +0000
Message-ID: <595951.patch.4b551db632c0@nixpkgs.nixlore.dev>
In-Reply-To: <595951@nixpkgs.nixlore.dev>
References: <595951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595951/commits/4b551db632c00c6bd1c446aa226c2d164b1dd45e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It imports awscli at runtime, which is scheduled for removal.

(cherry picked from commit 7b55fb369fa3398ff37cf898311c3a3f4da59f56)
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
