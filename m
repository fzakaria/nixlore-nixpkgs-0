From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] os-prober: 1.84 -> 1.85
Date: Sat, 29 Aug 2026 13:57:33 +0000
Message-ID: <554779.rc3886757306@nixpkgs.nixlore.dev>
In-Reply-To: <554779.patch.5bf6dfb0e718@nixpkgs.nixlore.dev>
References: <554779@nixpkgs.nixlore.dev> <554779.patch.5bf6dfb0e718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554779#discussion_r3886757306
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/os-prober.nix b/nixos/tests/os-prober.nix
> @@ -99,9 +99,11 @@ import ./make-test-python.nix (
>              desktop-file-utils
>              docbook5
>              docbook_xsl_ns
> +            hello

libcap-text-verifier is needed, but this one seems not to be - so imo: 

```patch
diff --git a/nixos/tests/os-prober.nix b/nixos/tests/os-prober.nix
index c1cb71dc75e4..7014cb6492d1 100644
--- a/nixos/tests/os-prober.nix
+++ b/nixos/tests/os-prober.nix
@@ -99,7 +99,6 @@ import ./make-test-python.nix (
             desktop-file-utils
             docbook5
             docbook_xsl_ns
-            hello
             kbd.dev
             kmod.dev
             libarchive.dev
@@ -114,7 +113,6 @@ import ./make-test-python.nix (
             perlPackages.JSON
             perlPackages.ListCompare
             perlPackages.XMLLibXML
-            # make-options-doc/default.nix
             (python3.withPackages (p: [ p.mistune ]))
             shared-mime-info
             sudo
```
