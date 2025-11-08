From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.prompt-toolkit: build from github, add maintainer
Date: Sat, 08 Nov 2025 02:51:45 +0000
Message-ID: <458904.c3505669708@nixpkgs.nixlore.dev>
In-Reply-To: <458904@nixpkgs.nixlore.dev>
References: <458904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458904#issuecomment-3505669708
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you actually build the package? For me it fails in `postPatch`. Also, `six` dependency is missing.

Here's what makes the package build. With it, I can run `aws-shell`.

```diff
diff --git a/pkgs/development/python-modules/prompt-toolkit/default.nix b/pkgs/development/python-modules/prompt-toolkit/default.nix
index e1ad03755362..11d78144c9f2 100644
--- a/pkgs/development/python-modules/prompt-toolkit/default.nix
+++ b/pkgs/development/python-modules/prompt-toolkit/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pytestCheckHook,
   setuptools,
+  six,
   wcwidth,
 }:
 
@@ -19,15 +20,12 @@ buildPythonPackage rec {
     hash = "sha256-ggCy7xTvOkjy6DgsO/rPNtQiAQ4FjsK4ShrvkIHioNQ=";
   };
 
-  postPatch = ''
-    # https://github.com/prompt-toolkit/python-prompt-toolkit/issues/1988
-    substituteInPlace src/prompt_toolkit/__init__.py \
-      --replace-fail 'metadata.version("prompt_toolkit")' '"${version}"'
-  '';
-
   build-system = [ setuptools ];
 
-  dependencies = [ wcwidth ];
+  dependencies = [
+    six
+    wcwidth
+  ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
```
