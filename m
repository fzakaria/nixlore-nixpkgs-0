From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sqlcheck: mark as broken on darwin
Date: Tue, 14 Oct 2025 08:23:37 +0000
Message-ID: <451899.patch.e78df7468834@nixpkgs.nixlore.dev>
In-Reply-To: <451899@nixpkgs.nixlore.dev>
References: <451899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451899/commits/e78df7468834f65b14012432742096fd6bb9789a
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlcheck/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sq/sqlcheck/package.nix b/pkgs/by-name/sq/sqlcheck/package.nix
index 71459054e513..ce91979bc39f 100644
--- a/pkgs/by-name/sq/sqlcheck/package.nix
+++ b/pkgs/by-name/sq/sqlcheck/package.nix
@@ -45,6 +45,7 @@ stdenv.mkDerivation rec {
     mainProgram = "sqlcheck";
     license = licenses.asl20;
     platforms = with platforms; unix ++ windows;
+    broken = stdenv.hostPlatform.isDarwin;
     maintainers = [ ];
   };
 }
