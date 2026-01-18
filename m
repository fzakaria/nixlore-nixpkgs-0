From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_wrapPython_in_nativeBuildInputs_breaks_cross-compilation_(?= =?utf-8?q?=E2=89=8851_affected_packages)?=
Date: Sun, 18 Jan 2026 12:15:38 +0000
Message-ID: <480392.c3765229692@nixpkgs.nixlore.dev>
In-Reply-To: <480392@nixpkgs.nixlore.dev>
References: <480392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480392#issuecomment-3765229692
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not all that familiar with this stuff, so maybe someone better will come along, but at a glance:
> 
> makePythonHook {
>   name = "wrap-python-hook";
>   propagatedBuildInputs = [ makeWrapper ];
>   substitutions.sitePackages = python.sitePackages;
>   substitutions.executable = python.interpreter;
>   substitutions.python = python.pythonOnBuildForHost;
>   substitutions.pythonHost = python;
> 
> It looks like it's attempting to differentiate build/host python. Maybe it should be using host/target instead?
> 
> I haven't tested this for real, but it should make it use the host python in the shebang:
> 
> --- a/pkgs/development/interpreters/python/wrap-python.nix
> +++ b/pkgs/development/interpreters/python/wrap-python.nix
> @@ -11,7 +11,7 @@ makePythonHook {
>    substitutions.sitePackages = python.sitePackages;
>    substitutions.executable = python.interpreter;
>    substitutions.python = python.pythonOnBuildForHost;
> -  substitutions.pythonHost = python;
> +  substitutions.pythonHost = python.pythonOnTargetForTarget;
>    substitutions.magicalSedExpression =
>      let
>        # Looks weird? Of course, it's between single quoted shell strings.
> 
> Obviously that's not a good change on it's own, but it might be heading in the right direction. That's assuming there's an actual problem here, and I'm not just misunderstanding things.

IIRC The reason why it's the way it currently is so the wrapPython works inside python package set because this [line](https://github.com/NixOS/nixpkgs/blob/1389cb40d6136f4ec7a0e6c761074d5d8ec8cc00/pkgs/development/interpreters/python/passthrufun.nix#L79) causes the hooks to not be spliced inside the sets own callPackage

I've tried to fix that issue a few times https://github.com/NixOS/nixpkgs/pull/228139
