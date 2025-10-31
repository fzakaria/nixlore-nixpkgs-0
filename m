From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nethack-qt: mark as broken on darwin
Date: Fri, 31 Oct 2025 21:30:33 +0000
Message-ID: <457356.patch.2856550b7abb@nixpkgs.nixlore.dev>
In-Reply-To: <457356@nixpkgs.nixlore.dev>
References: <457356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457356/commits/2856550b7abbb8d7d0c471d3cf20365dfaef44dc
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nethack/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/nethack/package.nix b/pkgs/by-name/ne/nethack/package.nix
index cda6763fd87b..db5b8c7b01c5 100644
--- a/pkgs/by-name/ne/nethack/package.nix
+++ b/pkgs/by-name/ne/nethack/package.nix
@@ -238,5 +238,6 @@ stdenvUsed.mkDerivation (finalAttrs: {
     platforms = if x11Mode then lib.platforms.linux else lib.platforms.unix;
     maintainers = with lib.maintainers; [ iedame ];
     mainProgram = "nethack";
+    broken = if qtMode then stdenv.hostPlatform.isDarwin else false;
   };
 })
