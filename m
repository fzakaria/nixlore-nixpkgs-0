From: "lk251" <lk251@noreply.codeberg.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] litellm: mark CVE-2026-40217 as known vulnerability
Date: Tue, 12 May 2026 13:42:07 +0000
Message-ID: <519432.patch.d2a60b6b3044@nixpkgs.nixlore.dev>
In-Reply-To: <519432@nixpkgs.nixlore.dev>
References: <519432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519432/commits/d2a60b6b3044820c5c9d2a46614a4c807f37d144
X-GitHub-Login: lk251
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: master is already on litellm 1.83.7; this metadata marker is specific to release-25.11's litellm 1.75.5.
---
 pkgs/development/python-modules/litellm/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
index 96917d8b1742..282a2540ff82 100644
--- a/pkgs/development/python-modules/litellm/default.nix
+++ b/pkgs/development/python-modules/litellm/default.nix
@@ -140,6 +140,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/BerriAI/litellm";
     changelog = "https://github.com/BerriAI/litellm/releases/tag/${src.tag}";
     license = lib.licenses.mit;
+    knownVulnerabilities = [
+      "CVE-2026-40217: arbitrary code execution via bytecode rewriting at /guardrails/test_custom_code in the LiteLLM proxy process."
+    ];
     maintainers = with lib.maintainers; [ happysalada ];
   };
 }
