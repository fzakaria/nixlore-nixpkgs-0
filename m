From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sylkserver: init module
Date: Fri, 21 Nov 2025 07:50:56 +0000
Message-ID: <463656.rc2548848031@nixpkgs.nixlore.dev>
In-Reply-To: <463656.rc2548758204@nixpkgs.nixlore.dev>
References: <463656@nixpkgs.nixlore.dev> <463656.rc2548758204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463656#discussion_r2548848031
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sylkserver/package.nix b/pkgs/by-name/sy/sylkserver/package.nix
> @@ -50,6 +52,17 @@ python3Packages.buildPythonApplication rec {
> [...]
> +  postInstall = ''
> +    for file in *.ini.sample; do
> +      install -Dm0644 $file $out/share/sylkserver/examples/''${file%.*}
> +    done
> +  '';
> +
> +  passthru = {
> +    tests = nixosTests.sylkserver;

I don't want to waste time arguing about a small detail, but inheriting individual tests seems counter-productive to me when you can use the whole attrset.

```nix
nix-repl> nixosTests = { sylkserver = { a = "hello"; b = "world"; }; }

nix-repl> tests = nixosTests.sylkserver                                

nix-repl> tests
{
  a = "hello";
  b = "world";
}
```

vs

```nix
nix-repl> nixosTests = { sylkserver-a = "hello"; sylkserver-b = "world"; }  

nix-repl> tests = { inherit (nixosTests) sylkserver-a sylkserver-b; }

nix-repl> tests
{
  sylkserver-a = "hello";
  sylkserver-b = "world";
}
```

Just because some pattern is used more than another doesn't make it the preferred one.

**PS:** we could call `a` and `b`, `sylkserver-a` and `sylkserver-b` respectively in the first example and the result would be exactly the same.
