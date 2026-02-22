From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-watcom-{bin,v2,v2-full}: set pname and version
Date: Sun, 22 Feb 2026 14:10:43 +0000
Message-ID: <493036.patch.2065890c71f3@nixpkgs.nixlore.dev>
In-Reply-To: <493036@nixpkgs.nixlore.dev>
References: <493036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493036/commits/2065890c71f39c750ad98955c739067aca57adc4
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/open-watcom/wrapper.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/open-watcom/wrapper.nix b/pkgs/development/compilers/open-watcom/wrapper.nix
index f82502c306e6..21aade8878e8 100644
--- a/pkgs/development/compilers/open-watcom/wrapper.nix
+++ b/pkgs/development/compilers/open-watcom/wrapper.nix
@@ -58,7 +58,8 @@ let
       name = "${open-watcom.passthru.prettyName}-${open-watcom.version}";
     in
     symlinkJoin {
-      inherit name;
+      inherit (open-watcom) version;
+      pname = open-watcom.passthru.prettyName;
 
       paths = [ open-watcom ];
 
