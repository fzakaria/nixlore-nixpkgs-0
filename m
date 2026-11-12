From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.uv-dynamic-versioning if Git has `withBreakingChanges = true`
Date: Thu, 12 Nov 2026 10:00:01 +0000
Message-ID: <587100.c6820525362@nixpkgs.nixlore.dev>
In-Reply-To: <587100@nixpkgs.nixlore.dev>
References: <587100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587100#issuecomment-6820525362
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following gets the build working again with both Git v2 and Git v3, but I'm not confident this is the fix we want to make, since I expect it'll break if and when we start using Git v3 / Git with breaking changes for the fetchers.

```diff
diff --git a/pkgs/development/python-modules/uv-dynamic-versioning/default.nix b/pkgs/development/python-modules/uv-dynamic-versioning/default.nix
index a2cc7d1e6eea..8d0bdd9ba360 100644
--- a/pkgs/development/python-modules/uv-dynamic-versioning/default.nix
+++ b/pkgs/development/python-modules/uv-dynamic-versioning/default.nix
@@ -50,6 +50,7 @@ buildPythonPackage rec {
   preCheck = ''
     git config --global user.email "nobody@example.com"
     git config --global user.name "Nobody"
+    git config --global init.defaultRefFormat files
   '';

   nativeCheckInputs = [
```
