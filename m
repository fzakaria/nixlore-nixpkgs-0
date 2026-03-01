From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wkhtmltopdf: fix eval in cross
Date: Sun, 01 Mar 2026 02:33:29 +0000
Message-ID: <494236.rc2868243771@nixpkgs.nixlore.dev>
In-Reply-To: <494236.rc2867873919@nixpkgs.nixlore.dev>
References: <494236@nixpkgs.nixlore.dev> <494236.rc2867873919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494236#discussion_r2868243771
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wk/wkhtmltopdf/package.nix b/pkgs/by-name/wk/wkhtmltopdf/package.nix
> @@ -94,6 +94,7 @@ in
>  stdenv.mkDerivation (
>    {
>      pname = "wkhtmltopdf";
> +    version = "none";

Yeah, it doesn't evaluate:

```
$ nix-env -f . -qaA wkhtmltopdf --argstr system x86_64-cygwin
error: derivation name missing
```

I'm running into this because I'm trying to use `nixpkgs-review` on cygwin, and it uses `nix-env` to enumerate packages.  This package and #494233 were the only things stopping it from working at the time I tested it.

This package is just very unusual in that it can't evaluate its name on an arbitrary platform.  There are other ways we could resolve this, but this seemed like the best option for now.
