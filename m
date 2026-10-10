From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stockfish: mark as broken if engine is newer than supported
Date: Sat, 10 Oct 2026 08:00:09 +0000
Message-ID: <572380.patch.491656f745db@nixpkgs.nixlore.dev>
In-Reply-To: <572380@nixpkgs.nixlore.dev>
References: <572380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572380/commits/491656f745db5964f08d2ebab94f74e18f884fb8
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package lags behind the engine releases.
Stockfish 19 was released over a month ago, but this package does not support it yet.

ref: https://github.com/py-stockfish/stockfish/blob/4ffa92bfb79e7c668ae1576bde45e3bb4ad269e0/tests/stockfish/test_models.py#L1432
---
 pkgs/development/python-modules/stockfish/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/stockfish/default.nix b/pkgs/development/python-modules/stockfish/default.nix
index 7f8f412ddce1..2dbe573ad356 100644
--- a/pkgs/development/python-modules/stockfish/default.nix
+++ b/pkgs/development/python-modules/stockfish/default.nix
@@ -49,5 +49,9 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/py-stockfish/stockfish/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jamerrq ];
+
+    # Upstream restricts supported engine versions and asserts them in tests.
+    # Support lags behind the latest engine release.
+    broken = lib.versionAtLeast stockfish.version "19";
   };
 })
