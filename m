From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jupyter{,-all}: set pname and version
Date: Sun, 22 Feb 2026 13:28:55 +0000
Message-ID: <493027.rc2837843033@nixpkgs.nixlore.dev>
In-Reply-To: <493027.patch.07e4a7a6be0b@nixpkgs.nixlore.dev>
References: <493027@nixpkgs.nixlore.dev> <493027.patch.07e4a7a6be0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493027#discussion_r2837843033
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter/default.nix b/pkgs/applications/editors/jupyter/default.nix
> @@ -14,6 +14,8 @@ let
>        makeWrapperArgs = [ "--prefix JUPYTER_PATH : ${jupyterPath}" ];
>      }).overrideAttrs
>        (oldAttrs: {
> +        inherit (python3.pkgs.notebook) version;
> +        pname = "jupyter";
>          meta = oldAttrs.meta // {

```suggestion
        meta = oldAttrs.meta // {
          inherit (python3.pkgs.notebook.meta) description homepage license teams 
```

Something like this could be done so it doesn't inherit all of the meta of python.
