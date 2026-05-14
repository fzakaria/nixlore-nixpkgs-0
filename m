From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.prowlpy: 1.1.5 -> 2.0.0
Date: Thu, 14 May 2026 19:42:13 +0000
Message-ID: <518879.c4454148391@nixpkgs.nixlore.dev>
In-Reply-To: <518879@nixpkgs.nixlore.dev>
References: <518879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518879#issuecomment-4454148391
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

httpx's setup hook unsets `SSL_CERT_FILE`:

https://github.com/NixOS/nixpkgs/blob/6e8ee92bef60952cafa5043b5a13c1a496895671/pkgs/development/python-modules/httpx/setup-hook.sh#L1-L3

This would fix the build:

```diff
diff --git a/pkgs/development/python-modules/pyreqwest/default.nix b/pkgs/development/python-modules/pyreqwest/default.nix
index 54ce46ed1eb0..d4a1bca96ab1 100644
--- a/pkgs/development/python-modules/pyreqwest/default.nix
+++ b/pkgs/development/python-modules/pyreqwest/default.nix
@@ -57,6 +57,15 @@ buildPythonPackage (finalAttrs: {
     yarl
   ];
 
+  preCheck = ''
+    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
+  '';
+
+  disabledTestPaths = [
+    # Requires running Docker daemon
+    "tests/test_examples.py"
+  ];
+
   meta = {
     changelog = "https://github.com/MarkusSintonen/pyreqwest/releases/tag/${finalAttrs.src.tag}";
     description = "Fast Python HTTP client based on Rust reqwest";
```

But I'm not sure if re-setting it in `preCheck` is the best solution. I'll go read up on why this setup hook was introduced in the first place.
