From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake: split into multiple files
Date: Sun, 01 Feb 2026 03:26:59 +0000
Message-ID: <433695.rc2750469245@nixpkgs.nixlore.dev>
In-Reply-To: <433695.patch.af366f391d85@nixpkgs.nixlore.dev>
References: <433695@nixpkgs.nixlore.dev> <433695.patch.af366f391d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433695#discussion_r2750469245
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake/formatter.nix b/flake/formatter.nix
> @@ -0,0 +1,14 @@
> +{ lib, ... }:
> +{
> +  outputs.formatter = lib.genAttrs (lib.filter (
> +    system:
> +    !lib.elem system [

See [`subtractLists`](https://noogle.dev/f/lib/subtractLists):

```nix
let
  exclusions = [...];
in
genAttrs (subtractLists exclusions flakeExposed) (...)
```
