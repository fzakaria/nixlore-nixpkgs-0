From: "imatpot" <imatpot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperglot: init at 0.7.3
Date: Sun, 21 Sep 2025 08:59:29 +0000
Message-ID: <444808.c3315819915@nixpkgs.nixlore.dev>
In-Reply-To: <444808@nixpkgs.nixlore.dev>
References: <444808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444808#issuecomment-3315819915
X-GitHub-Login: imatpot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

very strange. the diff to the working revision is also essentially just metadata/linking, so i also have no idea what could be causing this. they are also based on the same commit in `master`, and pointing to latest `master` didn't help, so it's not an upstream issue.

`git diff 9e372a9506d41d3ff95a39047e1c57c1ed80a4ae`
```diff
diff --git a/pkgs/by-name/hy/hyperglot/package.nix b/pkgs/by-name/hy/hyperglot/package.nix
index 7c144e3a511d..1cf1a80316ff 100644
--- a/pkgs/by-name/hy/hyperglot/package.nix
+++ b/pkgs/by-name/hy/hyperglot/package.nix
@@ -24,11 +24,14 @@ python3Packages.buildPythonApplication rec {

   build-system = [ python3Packages.setuptools ];

+  pythonImportsCheck = [ "hyperglot" ];
+
   passthru.updateScript = nix-update-script { };

   meta = {
     description = "A database and tools for detecting language support in fonts";
     homepage = "https://hyperglot.rosettatype.com";
+    changelog = "https://github.com/rosettatype/hyperglot/blob/${version}/CHANGELOG.md";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ imatpot ];
     mainProgram = "hyperglot";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0dfbba962745..04f7540226f2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6854,6 +6854,8 @@ self: super: with self; {

   hyperframe = callPackage ../development/python-modules/hyperframe { };

+  hyperglot = toPythonModule (pkgs.hyperglot.override { python3Packages = self; });
+
   hyperion-py = callPackage ../development/python-modules/hyperion-py { };

   hyperlink = callPackage ../development/python-modules/hyperlink { };
```
oh well, thanks for the review!
