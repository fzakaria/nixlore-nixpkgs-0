From: "hesprs" <190185753+hesprs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] cyberstrike: limit package to `x86_64-linux`
Date: Mon, 24 Aug 2026 11:53:16 +0000
Message-ID: <556047.patch.12e37d3ba47e@nixpkgs.nixlore.dev>
In-Reply-To: <556047@nixpkgs.nixlore.dev>
References: <556047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556047/commits/12e37d3ba47ed7733f6276ca4dc26f3d743aaa8b
X-GitHub-Login: hesprs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restrict package to `x86_64-linux`: original maintainers have only tested on `x86_64-linux`. It breaks on `aarch64-linux` and `aarch64-darwin` in practice, blocking upstream package updates.
---
 pkgs/by-name/cy/cyberstrike/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cy/cyberstrike/package.nix b/pkgs/by-name/cy/cyberstrike/package.nix
index 5e5ea2ff27a2..44a31bc488f2 100644
--- a/pkgs/by-name/cy/cyberstrike/package.nix
+++ b/pkgs/by-name/cy/cyberstrike/package.nix
@@ -174,5 +174,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "cyberstrike";
+    # Maintainers have never tested on other platforms, and the package breaks on aarch64-linux and aarch64-darwin in practice
+    platforms = [ "x86_64-linux" ];
   };
 })
