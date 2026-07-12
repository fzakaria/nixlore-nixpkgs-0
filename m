From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autopush-rs.services.{autoconnect,authoendpoint}: rename package attribute
Date: Sun, 12 Jul 2026 07:57:22 +0000
Message-ID: <540974.rc3565911440@nixpkgs.nixlore.dev>
In-Reply-To: <540974.rc3565855629@nixpkgs.nixlore.dev>
References: <540974@nixpkgs.nixlore.dev> <540974.rc3565855629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540974#discussion_r3565911440
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autopush-rs/service-autoendpoint.nix b/pkgs/by-name/au/autopush-rs/service-autoendpoint.nix
> @@ -15,8 +15,8 @@ in
>  {
>    _class = "service";
>    options = {
> -    package = lib.mkPackageOption pkgs "autopush-rs.out" { };

I look at lib/options.nix in `mkPackageOption` implementation, it uses `lib.attrByPath` to resolve the passed `name` argument, and it looks like specifying `lib.mkPackageOption pkgs "autopushrs.out" { }` is wrong syntactically and errors with `error: "autopush-rs.out" cannot be found in pkgs`, it was hidden by the fact that we set `package` value in the `passhthru` of the derivation, it should be `pkgs [ "autopush-rs" "out" ]`.

See in `nix repl -f '<nixpkgs>'`
```nix
nix-repl> x = lib.attrByPath [ "autopush-rs" ] (throw "not found") pkgs
nix-repl> y = lib.attrByPath [ "autopush-rs" "out" ] (throw "not found") pkgs
nix-repl> x == y
true

nix-repl> x = lib.attrByPath [ "autopush-rs" "fernet" ] (throw "not found") pkgs
nix-repl> y = lib.attrByPath [ "autopush-rs" "out" ] (throw "not found") pkgs
nix-repl> x == y
false

nix-repl> lib.attrByPath [ "autopush-rs.out" ] (throw "not found") pkgs
throw not found
```
As for `meta.outputsToInstall` its purpose is different, it is used to determine during install time what outputs to install into a profile by nix. Not during eval time when a package is referenced.
