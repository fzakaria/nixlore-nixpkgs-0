From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] jetbrains.*: expose libdbm, general cleanups
Date: Sun, 16 Aug 2026 16:25:59 +0000
Message-ID: <553326.rc3792217734@nixpkgs.nixlore.dev>
In-Reply-To: <553326.patch.d31d4cc946cc@nixpkgs.nixlore.dev>
References: <553326@nixpkgs.nixlore.dev> <553326.patch.d31d4cc946cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553326#discussion_r3792217734
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetbrains-libdbm/package.nix b/pkgs/by-name/je/jetbrains-libdbm/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    libx11
> +    libdbusmenu-jb
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "jetbrains";
> +    repo = "intellij-community";
> +    rev = "idea/${finalAttrs.version}";

I was worried we were pinning a branch for a second, but this _is_ a tag. Let's be explicit:

```suggestion
    tag = "idea/${finalAttrs.version}";
```
