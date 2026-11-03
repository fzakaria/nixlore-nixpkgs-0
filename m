From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gitignore: ignore node_modules at the root
Date: Tue, 03 Nov 2026 20:39:52 +0000
Message-ID: <582819.patch.cc7abb9e9155@nixpkgs.nixlore.dev>
In-Reply-To: <582819@nixpkgs.nixlore.dev>
References: <582819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582819/commits/cc7abb9e91555ed9dc13ad8c04f0bccad5eb7194
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Entering ci/github-script/shell.nix from the repository root links its
node_modules there.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .gitignore | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.gitignore b/.gitignore
index 4792063f47d8..92a1878c44da 100644
--- a/.gitignore
+++ b/.gitignore
@@ -30,6 +30,9 @@ __pycache__
 /AGENTS.md
 /CLAUDE.md
 
+# linked by importNpmLock's hook when a shell like ci/github-script/shell.nix is entered from the root
+/node_modules
+
 /pkgs/development/libraries/qt-5/*/tmp/
 /pkgs/desktops/kde-5/*/tmp/
 /pkgs/development/mobile/androidenv/xml/*
