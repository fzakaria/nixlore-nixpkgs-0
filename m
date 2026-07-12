From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.litellm: mark insecure
Date: Sun, 12 Jul 2026 20:15:15 +0000
Message-ID: <541176.patch.94a186f7e380@nixpkgs.nixlore.dev>
In-Reply-To: <541176@nixpkgs.nixlore.dev>
References: <541176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541176/commits/94a186f7e380f14d83f09a2e0b6ce5fe439278c6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/litellm/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
index a1f46b4d323f..352f5fc4c837 100644
--- a/pkgs/development/python-modules/litellm/default.nix
+++ b/pkgs/development/python-modules/litellm/default.nix
@@ -184,6 +184,10 @@ buildPythonPackage rec {
     mainProgram = "litellm";
     homepage = "https://github.com/BerriAI/litellm";
     changelog = "https://github.com/BerriAI/litellm/releases/tag/${src.tag}";
+    knownVulnerabilities = [
+      "CVE-2026-49468"
+      "CVE-2026-59822"
+    ];
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ happysalada ];
   };
