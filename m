From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.reflex: relax towncrier, unbreak
Date: Sat, 24 Oct 2026 15:00:46 +0000
Message-ID: <578347.patch.934357c57632@nixpkgs.nixlore.dev>
In-Reply-To: <578347@nixpkgs.nixlore.dev>
References: <578347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578347/commits/934357c576321b0ea9c99ec3e5d72b383c2f933c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reflex/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/reflex/default.nix b/pkgs/development/python-modules/reflex/default.nix
index 9c90ce1a0f8d..2167dac11878 100644
--- a/pkgs/development/python-modules/reflex/default.nix
+++ b/pkgs/development/python-modules/reflex/default.nix
@@ -86,6 +86,7 @@ let
 
       postPatch = lib.optionalString (pname == "reflex-release") ''
         substituteInPlace pyproject.toml \
+          --replace-fail '"towncrier >=24.8.0,<26"' '"towncrier"' \
           --replace-fail '"hatchling == 1.31.0"' '"hatchling"' \
           --replace-fail '"uv-dynamic-versioning == 0.14.0"' '"uv-dynamic-versioning"'
       '';
