From: "Chahatpreet Singh" <c@chahat.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-zulip-bridge: relax mautrix upper bound
Date: Sat, 09 May 2026 22:01:46 +0000
Message-ID: <518512.patch.9ad7f845da77@nixpkgs.nixlore.dev>
In-Reply-To: <518512@nixpkgs.nixlore.dev>
References: <518512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518512/commits/9ad7f845da77dc5b83f7ae4816af1eb24c0cab3a
X-GitHub-Login: singhc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pyproject.toml pins mautrix>=0.20,<0.21, but nixpkgs ships
mautrix 0.21.0. The cap is conservative; the package works fine
against 0.21. Use pythonRelaxDeps to lift the bound.

Fixes pythonRuntimeDepsCheckHook failure:
  mautrix<0.21,>=0.20 not satisfied by version 0.21.0

ZHF: #516381
---
 pkgs/by-name/ma/matrix-zulip-bridge/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/matrix-zulip-bridge/package.nix b/pkgs/by-name/ma/matrix-zulip-bridge/package.nix
index 79342c4081e9..84fbfdffa862 100644
--- a/pkgs/by-name/ma/matrix-zulip-bridge/package.nix
+++ b/pkgs/by-name/ma/matrix-zulip-bridge/package.nix
@@ -36,6 +36,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pythonRelaxDeps = [
     "bidict"
     "markdownify"
+    "mautrix"
     "ruamel-yaml"
     "zulip-emoji-mapping"
   ];
