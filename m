From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gi-docgen: fix build with structuredAttrs, clean up
Date: Tue, 16 Dec 2025 23:18:47 +0000
Message-ID: <471476.rc2625062540@nixpkgs.nixlore.dev>
In-Reply-To: <471476.rc2625000411@nixpkgs.nixlore.dev>
References: <471476@nixpkgs.nixlore.dev> <471476.rc2625000411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471476#discussion_r2625062540
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gi-docgen/package.nix b/pkgs/by-name/gi/gi-docgen/package.nix
> @@ -27,7 +28,7 @@ python3.pkgs.buildPythonApplication rec {
>      ninja
>    ];
>  
> -  pythonPath = with python3.pkgs; [
> +  propagatedBuildInputs = with python3.pkgs; [

Unfortunately that indeed does also pollute the propagated build inputs.
A weird issue is that the wrapper does get partially populated (e.g. `jinja2` and `markupsafe` are added where `markdown` is not), so I'll probably have to dig deeper into the wrapper generation code, that is probably doing something that is not compatible with `__structuredAttrs` at a lower level then... Drafting this PR for now - will open a new one if the solution is indeed way deeper into the system.
