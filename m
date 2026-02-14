From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] various: refactor and move to pkgs/by-name
Date: Sat, 14 Feb 2026 04:52:06 +0000
Message-ID: <486114.rc2806997855@nixpkgs.nixlore.dev>
In-Reply-To: <486114.rc2806725820@nixpkgs.nixlore.dev>
References: <486114@nixpkgs.nixlore.dev> <486114.rc2806725820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486114#discussion_r2806997855
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/sks/package.nix b/pkgs/by-name/sk/sks/package.nix

hmmm
```
$ nix eval .#ocaml-ng.ocamlPackages_4_12.ocaml.drvAttrs | sd '«|»' '"' | nixfmt > ocaml-normal.nix
$ nix eval .#pkgsStatic.sks.nativeBuildInputs --apply 'x: (builtins.head x).drvAttrs' | sd '«|»' '"' | nixfmt > ocaml-in-sks.nix
```

```diff
--- ocaml-normal.nix  2026-02-14 05:47:01.277888856 +0100
+++ ocaml-in-sks.nix  2026-02-14 05:47:27.920102301 +0100
@@ -13,7 +13,7 @@
   cmakeFlags = [ ];
   configureFlags = [
     "--host=x86_64-unknown-linux-gnu"
-    "--target=x86_64-unknown-linux-gnu"
+    "--target=x86_64-unknown-linux-musl"
   ];
   configurePlatforms = [
     "host"
```
