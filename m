From: "Jakob Stender Guldberg" <jakob1379@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] t3code: add code-cursor runtime option
Date: Mon, 08 Jun 2026 06:47:42 +0000
Message-ID: <529406.patch.e8100379ac27@nixpkgs.nixlore.dev>
In-Reply-To: <529406@nixpkgs.nixlore.dev>
References: <529406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529406/commits/e8100379ac27a0f7504a1e11a996558ae76ac34e
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/t3/t3code/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
index e6ea715e5e33..d7604e4a51d4 100644
--- a/pkgs/by-name/t3/t3code/package.nix
+++ b/pkgs/by-name/t3/t3code/package.nix
@@ -27,6 +27,8 @@
   claude-code,
   enableCodex ? true,
   codex,
+  enableCursor ? false,
+  code-cursor,
   enableGitHub ? true,
   gh,
   enableGit ? true,
@@ -55,6 +57,7 @@ stdenv.mkDerivation (
       ++ lib.optionals enableBitbucket [ bitbucket-cli ]
       ++ lib.optionals enableClaude [ claude-code ]
       ++ lib.optionals enableCodex [ codex ]
+      ++ lib.optionals enableCursor [ code-cursor ]
       ++ lib.optionals enableGitHub [ gh ]
       ++ lib.optionals enableGit [ git ]
       ++ lib.optionals enableGitLab [ glab ]
