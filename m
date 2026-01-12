From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildPython*: extend overrideStdenvCompat to fixed-point arguments
Date: Mon, 12 Jan 2026 09:53:14 +0000
Message-ID: <477208.rc2681544846@nixpkgs.nixlore.dev>
In-Reply-To: <477208.rc2676315707@nixpkgs.nixlore.dev>
References: <477208@nixpkgs.nixlore.dev> <477208.rc2676315707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477208#discussion_r2681544846
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -418,6 +418,7 @@ lib.extendMkDerivation {
>            optional-dependencies
>            ;
>          updateScript = nix-update-script { };
> +        ${if attrs.stdenv or null != null then "__stdenvPythonCompat" else null} = attrs.stdenv;


> > Otherwise, we risk inf-rec. After the compatibility override is applied, `attrs.stdenv` will still be present, but it'll no longer be different.
> 
> Could you demonstrate how this could result in infinite recursion?

Maybe I'm wrong, but I couldn't identify a "base case" without this. Essentially, when `stdenv` is specified via fp-args we can't `removeAttrs args ["stdenv"]`.

1. User specifies `stdenv` arg
2. Implementation adds `__stdenvPythonCompat`
3. Compat layer finds `result.__stdenvCompat`
4. Compat layer overrides `stdenv`
5. Compat layer reapplies original args
   - `stdenv` is still defined in args, but is now equal to `result.__stdenvPythonCompat`
6. Implementation adds `__stdenvPythonCompat`
   - Redundantly, because at this point `args.stdenv == stdenv`.
7. Goto step 3
