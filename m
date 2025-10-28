From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.curl-cffi: 0.12.0 -> 0.14.0b2
Date: Tue, 28 Oct 2025 22:51:50 +0000
Message-ID: <454616.rc2471265692@nixpkgs.nixlore.dev>
In-Reply-To: <454616.rc2471224369@nixpkgs.nixlore.dev>
References: <454616@nixpkgs.nixlore.dev> <454616.rc2471224369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454616#discussion_r2471265692
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/curl-cffi/default.nix b/pkgs/development/python-modules/curl-cffi/default.nix
> @@ -81,6 +83,25 @@ buildPythonPackage rec {
> [...]
> +    # "tests/unittest/test_async.py"
> +    # "tests/unittest/test_async_session.py"
> +    # "tests/unittest/test_cookies.py"
> +    # "tests/unittest/test_curl.py"
> +    "tests/unittest/test_headers.py"
> +    "tests/unittest/test_impersonate.py"
> +    "tests/unittest/test_requests.py"
> +    "tests/unittest/test_upload.py"

```
   disabledTestPaths = [
     # test accesses network
     "tests/unittest/test_smoke.py::test_async"
+  ]
+  ++ lib.optional stdenv.isDarwin [
+    "tests/unittest/conftest.py"
+    "tests/unittest/test_async.py"
+    "tests/unittest/test_async_session.py"
+    "tests/unittest/test_cookies.py"
+    "tests/unittest/test_curl.py"
+    "tests/unittest/test_headers.py"
+    "tests/unittest/test_impersonate.py"
+    "tests/unittest/test_requests.py"
+    "tests/unittest/test_upload.py"
+
+    # Hangs while testing
+    "tests/unittest/test_websockets.py"
   ];
```
This is what I'm seeing.
