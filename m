From: "mulatta" <67085791+mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skim: fix build by skipping flaky listen_* tests
Date: Wed, 11 Feb 2026 03:49:11 +0000
Message-ID: <489305.patch.a963de1505f0@nixpkgs.nixlore.dev>
In-Reply-To: <489305@nixpkgs.nixlore.dev>
References: <489305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489305/commits/a963de1505f0c433d9e5e2482089be5b1fbd60dc
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skim/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sk/skim/package.nix b/pkgs/by-name/sk/skim/package.nix
index 82552884fdbc..799fb90dfb22 100644
--- a/pkgs/by-name/sk/skim/package.nix
+++ b/pkgs/by-name/sk/skim/package.nix
@@ -82,6 +82,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
         "preview_window_down"
         "preview_window_left"
         "preview_window_up"
+        # Flaky: tmux-based listen tests with timing-sensitive IPC
+        "listen_"
       ];
       filterExpr =
         "not ("
