From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_wrapPython_in_nativeBuildInputs_breaks_cross-compilation_(?= =?utf-8?q?=E2=89=8851_affected_packages)?=
Date: Thu, 15 Jan 2026 15:46:44 +0000
Message-ID: <480392.c3755499609@nixpkgs.nixlore.dev>
In-Reply-To: <480392@nixpkgs.nixlore.dev>
References: <480392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480392#issuecomment-3755499609
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not all that familiar with this stuff, so maybe someone better will come along, but at a glance:

```nix
makePythonHook {
  name = "wrap-python-hook";
  propagatedBuildInputs = [ makeWrapper ];
  substitutions.sitePackages = python.sitePackages;
  substitutions.executable = python.interpreter;
  substitutions.python = python.pythonOnBuildForHost;
  substitutions.pythonHost = python;
```

It looks like it's attempting to differentiate build/host python.  Maybe it should be using host/target instead?

I haven't tested this for real, but it should make it use the host python in the shebang:

```diff
--- a/pkgs/development/interpreters/python/wrap-python.nix
+++ b/pkgs/development/interpreters/python/wrap-python.nix
@@ -11,7 +11,7 @@ makePythonHook {
   substitutions.sitePackages = python.sitePackages;
   substitutions.executable = python.interpreter;
   substitutions.python = python.pythonOnBuildForHost;
-  substitutions.pythonHost = python;
+  substitutions.pythonHost = python.pythonOnTargetForTarget;
   substitutions.magicalSedExpression =
     let
       # Looks weird? Of course, it's between single quoted shell strings.
```

Obviously that's not a good change on it's own, but it might be heading in the right direction.  That's assuming there's an actual problem here, and I'm not just misunderstanding things.
