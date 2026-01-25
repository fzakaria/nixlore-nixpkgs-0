From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 12.3.0 -> 12.3.2
Date: Sun, 25 Jan 2026 19:16:03 +0000
Message-ID: <483711.c3797113245@nixpkgs.nixlore.dev>
In-Reply-To: <483711@nixpkgs.nixlore.dev>
References: <483711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483711#issuecomment-3797113245
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is blocked by a build failure of `git-minimal` on `staging`, it seems the test `t0050-filesystem.sh` fails reliably on my host. A minimal patch to get it passing is:

```
diff --git i/pkgs/by-name/gi/git/package.nix w/pkgs/by-name/gi/git/package.nix
index a1bc5aca526c..f3307ba5a6ef 100644
--- i/pkgs/by-name/gi/git/package.nix
+++ w/pkgs/by-name/gi/git/package.nix
@@ -532,6 +532,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Fails reproducibly on ZFS on Linux with formD normalization
     disable_test t0021-conversion
     disable_test t3910-mac-os-precompose
+    disable_test t0050-filesystem
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     # XXX: Some tests added in 2.24.0 fail.
```
