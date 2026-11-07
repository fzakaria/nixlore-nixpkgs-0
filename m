From: "Oscar Gabriel Lezcano Ortellado" <161733470+OscarLezcano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] opencode: fix Linux outputHash
Date: Sat, 07 Nov 2026 22:27:12 +0000
Message-ID: <584721.patch.9aabc7acd8a4@nixpkgs.nixlore.dev>
In-Reply-To: <584721@nixpkgs.nixlore.dev>
References: <584721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584721/commits/9aabc7acd8a4a93c97695e50ae1b97558a6a4a3c
X-GitHub-Login: OscarLezcano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 59e30d748996..d592f0e51c5e 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -79,8 +79,9 @@ let
 
       outputHash =
         if stdenv.hostPlatform.isLinux then
-          "sha256-UOF9owEBSuVKX/hBhef7Wr4ymlNgTL21BiVBr+9a8Zo="
+          "sha256-e8mDIxjjiSQ9AZEZJ6WL2FxrH62iX7WIwQnfvgFD3H0="
         else if stdenv.hostPlatform.isDarwin then
+	  # It likely needs replacing too, but I have no idea how to test it.
           "sha256-6VvzodSiEko+Q9UldOJ0V4eV2Gd6JelpYNUMBnI5W/c="
         else
           throw "Unsupported platform";
