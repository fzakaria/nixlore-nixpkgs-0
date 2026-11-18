From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/23] karp: fix updateScript tag prefix
Date: Wed, 18 Nov 2026 18:19:10 +0000
Message-ID: <590018.patch.2b4af9706a07@nixpkgs.nixlore.dev>
In-Reply-To: <590018@nixpkgs.nixlore.dev>
References: <590018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590018/commits/2b4af9706a0753992a729886d205f2826aa173a1
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream tags releases as v<version>, but unstableGitUpdater expects the nearest git tag to start with a digit, so the bot stops with "Last tag 'v25.03.80' does not start with a digit". Set tagPrefix = "v", so the next version is 25.03.80-unstable-DATE. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/ka/karp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/karp/package.nix b/pkgs/by-name/ka/karp/package.nix
index 5a43ee361ab2..ccfcb7a93fbf 100644
--- a/pkgs/by-name/ka/karp/package.nix
+++ b/pkgs/by-name/ka/karp/package.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation {
     qt6.qtwebengine
   ];
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
 
   meta = {
     homepage = "https://apps.kde.org/karp/";
