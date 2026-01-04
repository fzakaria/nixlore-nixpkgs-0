From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] treewide: use overlays to pass a custom stdenv to buildPythonPackage / bulidPythonApplication
Date: Sun, 04 Jan 2026 19:00:34 +0000
Message-ID: <476401.rc2659861622@nixpkgs.nixlore.dev>
In-Reply-To: <476401.patch.8c40583b0e0b@nixpkgs.nixlore.dev>
References: <476401@nixpkgs.nixlore.dev> <476401.patch.8c40583b0e0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476401#discussion_r2659861622
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
> @@ -30,12 +30,10 @@ let
>    pname = "torchvision";
>    version = "0.24.1";
>  in
> -buildPythonPackage {
> +(buildPythonPackage.override { stdenv = torch.stdenv; }) {

More an FYI than actual feedback, but these parens are unnecessary:

```suggestion
buildPythonPackage.override { stdenv = torch.stdenv; } {
```

I can see the argument for them adding clarity, but personally I'd have omitted them.

Same for other cases, of course.
