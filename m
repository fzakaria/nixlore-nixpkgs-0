From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [backport release-26.05] python3Packages.dulwich: 1.2.15 -> 1.2.21
Date: Mon, 26 Oct 2026 23:17:25 +0000
Message-ID: <579339.c6429607229@nixpkgs.nixlore.dev>
In-Reply-To: <579339@nixpkgs.nixlore.dev>
References: <579339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579339#issuecomment-6429607229
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are missing some other stuff from master:

```diff
@@ -61,7 +63,7 @@ buildPythonPackage (finalAttrs: {
     https = [ urllib3 ];
     merge = [ merge3 ];
     pgp = [
-      gpgme
+      gpg
       gnupg
     ];
     paramiko = [ paramiko ];
@@ -74,6 +76,7 @@ buildPythonPackage (finalAttrs: {
     glibcLocales
     openssh # for ssh-keygen
     pytestCheckHook
+    writableTmpDirAsHomeHook
   ]
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;

@@ -84,10 +87,6 @@ buildPythonPackage (finalAttrs: {
     "SharedRepositoryTests"
   ];

-  preCheck = ''
-    export TMPDIR=$(mktemp -d)
-  '';
-
   disabledTestPaths = [
     # AssertionError: GPGMEError not raised
     "tests/test_signature.py::GPGSignatureVendorTests::test_verify_invalid_signature"
(END)
```

Please cherry pick the intermediary commits.
