From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter350: init at 3.50.1
Date: Fri, 13 Nov 2026 05:41:28 +0000
Message-ID: <587442.rc4560067191@nixpkgs.nixlore.dev>
In-Reply-To: <587442.r5886708012@nixpkgs.nixlore.dev>
References: <587442@nixpkgs.nixlore.dev> <587442.r5886708012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587442#discussion_r4560067191
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -49,12 +50,12 @@ symlinkJoin {
>  
>    paths = [
>      (callPackage ./cli.nix common)
> -    (callPackage ./gui.nix common)
> +    (callPackage ./gui.nix (common // { flutter = flutter347; }))

Optional nit: could pin in `gui.nix` instead, like other Flutter apps, so `package.nix` stays unchanged:
```diff
-  flutter,
+  flutter347,
...
-flutter.buildFlutterApplication {
+flutter347.buildFlutterApplication {
```
