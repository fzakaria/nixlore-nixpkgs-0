From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.formats.configobj: init
Date: Tue, 16 Jun 2026 06:04:13 +0000
Message-ID: <531952.rc3418465357@nixpkgs.nixlore.dev>
In-Reply-To: <531952.patch.29c66c6eaac5@nixpkgs.nixlore.dev>
References: <531952@nixpkgs.nixlore.dev> <531952.patch.29c66c6eaac5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531952#discussion_r3418465357
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/configobj/default.nix b/pkgs/pkgs-lib/formats/configobj/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    serializableValueWith
> +    ;
> +in
> +{
> +  format =
> +    { ... }:
> +    {
> +      type = serializableValueWith { typeName = "ConfigObj mapping"; };

`serializableValueWith` is implemented as:
https://github.com/NixOS/nixpkgs/blob/567a49d1913ce81ac6e9582e3553dd90a955875f/lib/types.nix#L1607-L1621

This will accept essentially any non-nullable JSON-compatible nix, which still seems a bit too permissive... I'm not sure an INI-like format would support attrs-within-lists, for example?
```nix
{
  foo = [
    "bar"
    { baz = true; }
    { list = [ 1 2 3 ]; }
    456
  ];
}
```
is this valid configobj?

For comparison, INI's type is:
https://github.com/NixOS/nixpkgs/blob/567a49d1913ce81ac6e9582e3553dd90a955875f/pkgs/pkgs-lib/formats.nix#L296
https://github.com/NixOS/nixpkgs/blob/567a49d1913ce81ac6e9582e3553dd90a955875f/pkgs/pkgs-lib/formats.nix#L248-L253
https://github.com/NixOS/nixpkgs/blob/567a49d1913ce81ac6e9582e3553dd90a955875f/pkgs/pkgs-lib/formats.nix#L288-L292
https://github.com/NixOS/nixpkgs/blob/567a49d1913ce81ac6e9582e3553dd90a955875f/pkgs/pkgs-lib/formats.nix#L216-L225
