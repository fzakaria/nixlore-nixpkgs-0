From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspycmd: 9.1 -> 11.1
Date: Thu, 15 Oct 2026 04:09:26 +0000
Message-ID: <566467.rc4278911790@nixpkgs.nixlore.dev>
In-Reply-To: <566467.patch.b9ba0e1202a6@nixpkgs.nixlore.dev>
References: <566467@nixpkgs.nixlore.dev> <566467.patch.b9ba0e1202a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566467#discussion_r4278911790
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/il/ilspycmd/package.nix b/pkgs/by-name/il/ilspycmd/package.nix
> @@ -7,16 +7,17 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "icsharpcode";
>      repo = "ILSpy";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-YkZEStCI6Omu8HgClm5qHnXxm5pKJVILtbydY8vAFic=";
> +    hash = "sha256-AaXFnAEugUdQ1MUx31rYS/9H+bUlenGCRwOxLXkIMnk=";
>    };

Currently, the version string is `11.1.0-no-branch`. This happens because the build is not able to determine the commit count. I would recommend we change this to the following to match upstream versioning:

```nix
  src = fetchFromGitHub {
    owner = "icsharpcode";
    repo = "ILSpy";
    tag = "v${finalAttrs.version}";
    leaveDotGit = true;  # Keep the .git folder for version
    deepClone = true; # Deep clone for commit history
    hash = "sha256-+Z6ji+mY2dQR5V0UhL/WPU7rLYaQiBcK/Fk5swB0d3g=";
  };

  nativeBuildInputs = [
    git # Add for version string
    powershell
  ]
  ++ lib.optionals (stdenvNoCC.hostPlatform.isDarwin && stdenvNoCC.hostPlatform.isAarch64) [
    darwin.autoSignDarwinBinariesHook
  ];
```
