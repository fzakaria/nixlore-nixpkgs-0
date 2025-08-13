From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.webdriver-manager: not available on Darwin
Date: Wed, 13 Aug 2025 06:42:52 +0000
Message-ID: <430566.c3182382726@nixpkgs.nixlore.dev>
In-Reply-To: <430566@nixpkgs.nixlore.dev>
References: <430566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430566#issuecomment-3182382726
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried disabling the failing tests (access file paths outside of sandbox)

```nix
  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
     "test_custom_logger"
     "test_validate_response_value_error_not_200_and_not_404"
     "test_validate_response_value_error_404"
  ];
```

but these 3 are the only tests enabled for darwin (others disabled by `disabledTestPaths`). So might as well just disable checks on darwin:

```nix
  doCheck = !stdenv.hostPlatform.isDarwin;
```

It builds but I didn't test the functionality.

```diff
diff --git i/pkgs/development/python-modules/webdriver-manager/default.nix w/pkgs/development/python-modules/webdriver-manager/default.nix
index beee52645bb8..291949a0add3 100644
--- i/pkgs/development/python-modules/webdriver-manager/default.nix
+++ w/pkgs/development/python-modules/webdriver-manager/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   packaging,
@@ -44,6 +45,7 @@ buildPythonPackage rec {

   pythonImportsCheck = [ "webdriver_manager" ];

+  doCheck = !stdenv.hostPlatform.isDarwin;
   disabledTestPaths = [
     # Tests require network access and browsers available
     "tests_negative/"
@@ -68,6 +70,5 @@ buildPythonPackage rec {
     changelog = "https://github.com/SergeyPirogov/webdriver_manager/blob/${version}/CHANGELOG.md";
     license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
-    platforms = platforms.linux;
   };
 }
```
