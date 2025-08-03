From: "Alex Dehnert" <adehnert@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] salt: Build with the cryptography module
Date: Sun, 03 Aug 2025 06:05:16 +0000
Message-ID: <430533.patch.d0aa9c4a8ff4@nixpkgs.nixlore.dev>
In-Reply-To: <430533@nixpkgs.nixlore.dev>
References: <430533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430533/commits/d0aa9c4a8ff4fd944c04c0d136c6cc295dd831ef
X-GitHub-Login: dehnert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, both the master and minion give errors like "NameError:
name 'rsa' is not defined", while with it they both run fine. This is
presumably because Salt just ignores import errors of the cryptography
library[1], so rather than erroring immediately on startup it takes a while
(at least for the minion).

[1] https://github.com/saltstack/salt/blob/master/salt/crypt.py#L50
---
 pkgs/by-name/sa/salt/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sa/salt/package.nix b/pkgs/by-name/sa/salt/package.nix
index 1608a9078ff6..ff4c95345d9a 100644
--- a/pkgs/by-name/sa/salt/package.nix
+++ b/pkgs/by-name/sa/salt/package.nix
@@ -47,6 +47,7 @@ python3.pkgs.buildPythonApplication rec {
   propagatedBuildInputs =
     with python3.pkgs;
     [
+      cryptography
       distro
       jinja2
       jmespath
