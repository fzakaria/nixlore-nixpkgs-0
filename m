From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boost: boost189 -> boost191
Date: Thu, 04 Jun 2026 18:15:57 +0000
Message-ID: <525607.c4624925760@nixpkgs.nixlore.dev>
In-Reply-To: <525607@nixpkgs.nixlore.dev>
References: <525607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525607#issuecomment-4624925760
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I actually don't know how to pin Nix to use an older boost, and since boost191 hasn't reached master

It's just a matter of doing this:

```diff
diff --git a/pkgs/tools/package-management/nix/dependencies.nix b/pkgs/tools/package-management/nix/dependencies.nix
index ed5a63ce3ecf..91a148f15f27 100644
--- a/pkgs/tools/package-management/nix/dependencies.nix
+++ b/pkgs/tools/package-management/nix/dependencies.nix
@@ -34,5 +34,7 @@ regular@{
       # only a stripped down version is built which takes a lot less resources to build
       requiredSystemFeatures = [ ];
     };
+
+    boost = pkgs.boost191;
   };
 }
```
