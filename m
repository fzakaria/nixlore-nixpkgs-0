From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] oracle-instantclient: fix eval on unsupported systems
Date: Thu, 16 Jul 2026 16:38:40 +0000
Message-ID: <542642.patch.55791a76a2a0@nixpkgs.nixlore.dev>
In-Reply-To: <542642@nixpkgs.nixlore.dev>
References: <542642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542642/commits/55791a76a2a0f84e37529205f6bd63ba3a12e251
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/oracle-instantclient/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/or/oracle-instantclient/package.nix b/pkgs/by-name/or/oracle-instantclient/package.nix
index aeae686adf0c..9d1d30d9d04e 100644
--- a/pkgs/by-name/or/oracle-instantclient/package.nix
+++ b/pkgs/by-name/or/oracle-instantclient/package.nix
@@ -17,7 +17,7 @@ assert odbcSupport -> unixodbc != null;
 let
   inherit (lib) optional optionalString;
 
-  throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
+  throwSystem = "unsupported";
 
   # assemble list of components
   components = [
