From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.zdaemon: mark as broken
Date: Sun, 05 Oct 2025 15:08:49 +0000
Message-ID: <448878.c3369120166@nixpkgs.nixlore.dev>
In-Reply-To: <448878@nixpkgs.nixlore.dev>
References: <448878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448878#issuecomment-3369120166
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the start of a patch to get it working, but i am not confident enough, especially with the `self.options.python`
```patch
--- a/pkgs/development/python-modules/zdaemon/default.nix
+++ b/pkgs/development/python-modules/zdaemon/default.nix
@@ -23,6 +23,14 @@ buildPythonPackage rec {
 
   dependencies = [ zconfig ];
 
+  postPatch = ''
+   substituteInPlace pyproject.toml \
+     --replace-fail "<= 75.6.0" ""
+
+   substituteInPlace src/zdaemon/zdctl.py \
+      --replace-fail "args = [self.options.python, " "args = ["
+  '';
+
   pythonImportsCheck = [ "zdaemon" ];
 
   # require zc-customdoctests but it is not packaged
```
