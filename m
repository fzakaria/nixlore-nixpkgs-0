From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trailbase: 0.32.2 -> 0.35.7; fix version & build lib from src
Date: Wed, 30 Sep 2026 13:46:27 +0000
Message-ID: <568299.rc4145278420@nixpkgs.nixlore.dev>
In-Reply-To: <568299.rc4145241358@nixpkgs.nixlore.dev>
References: <568299@nixpkgs.nixlore.dev> <568299.rc4145241358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568299#discussion_r4145278420
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trailbase/default.nix b/pkgs/development/python-modules/trailbase/default.nix
> @@ -69,17 +56,24 @@ buildPythonPackage (finalAttrs: {
>  
>    pythonImportsCheck = [ "trailbase" ];
>  
> -  passthru.updateScript = nix-update-script { };
> +  # nixpkgs-update: no auto update
> +  #  (automatically sycned with trailbase package)

The `trailbase` package defines an update script and the python module inherits the former's source, so it's automatically updated. Now, here I disable auto-update because python modules implicitly have an update script, which I don't want to be triggered (because it's redundant).

You can see this in the REPL:

```
nix-repl> python3Packages.trailbase.passthru.updateScript
[ "/nix/store/5iaf8jhfy3p2snck3b321pjhgfk6n8z7-nix-update-1.16.0/bin/nix-update" ]
```
