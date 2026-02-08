From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] htgettoken: prefix instead of set for PYTHONPATH
Date: Sun, 08 Feb 2026 18:24:48 +0000
Message-ID: <488413.patch.121ce67bf8ad@nixpkgs.nixlore.dev>
In-Reply-To: <488413@nixpkgs.nixlore.dev>
References: <488413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488413/commits/121ce67bf8adfd01f8abed732a7657a816811aca
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/htgettoken/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ht/htgettoken/package.nix b/pkgs/by-name/ht/htgettoken/package.nix
index cad6573bc572..7f94f37d9dc1 100644
--- a/pkgs/by-name/ht/htgettoken/package.nix
+++ b/pkgs/by-name/ht/htgettoken/package.nix
@@ -24,7 +24,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   postInstall = with python3.pkgs; ''
     wrapProgram $out/bin/htgettoken \
-      --set PYTHONPATH "${
+      --prefix PYTHONPATH : "${
         makePythonPath [
           gssapi
           paramiko
