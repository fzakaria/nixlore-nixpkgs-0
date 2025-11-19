From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {swt,tuxguitar}: several small fixes
Date: Wed, 19 Nov 2025 23:51:59 +0000
Message-ID: <462254.c3555112020@nixpkgs.nixlore.dev>
In-Reply-To: <462254@nixpkgs.nixlore.dev>
References: <462254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462254#issuecomment-3555112020
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

are programs working with newer swt from this pr? With tuxguitar I get an error on x8664linux `Libraries for platform gtk cannot be loaded because of incompatible environment`

I am running kde plasma

tuxguitar works with older swt swt4.34
```

❯ git diff                   
diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
index 0fa30acebf21..2f71a1f97813 100644
--- a/pkgs/by-name/tu/tuxguitar/package.nix
+++ b/pkgs/by-name/tu/tuxguitar/package.nix
@@ -248,7 +248,7 @@ stdenv.mkDerivation (finalAttrs: {
       outputHash = finalAttrs.finalPackage.passthru.mavenDepsHashes.${stdenv.hostPlatform.system};
     };
     mavenDepsHashes = {
-      x86_64-linux = "sha256-p0YVx0ZvFaJ9kWu9oIP+uxk4AWzcTAUgBPMsmgounkQ=";
+      x86_64-linux = "sha256-qSZ/8fEbLyED90VO0c6jNeL0CJhWVr3ny1Kq5BFnYYo=";
       aarch64-linux = "sha256-gXSUYNv7BheIgpbY3cXKj+isaMzuS+Gf4cKBzXuOVZw=";
       aarch64-darwin = "sha256-bhLNcpenc6VNrMbzijX7WxaK/8Gi8EAGK6ibH9QKpVI=";
     };

```
```
git log|head
commit 3c5c98ef3069a99d722a0b1abd0a861841670f6f
Author: Doron Behar <doron.behar@gmail.com>
Date:   Wed Nov 19 10:50:28 2025 +0200

    swt: mark as broken on x86_64-darwin
    
    https://github.com/NixOS/nixpkgs/pull/462254#issuecomment-3548376678

commit 81f238a9acb979fcbd2d3ef0a74bdc278c174832
```
```
nix run .#tuxguitar
warning: Git tree '/home/dev/Documents/nixpkgs' is dirty
Libraries for platform gtk cannot be loaded because of incompatible environment
```
