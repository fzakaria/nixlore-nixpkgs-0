From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: drop bundled plugins
Date: Tue, 23 Dec 2025 01:37:35 +0000
Message-ID: <470147.rc2641677741@nixpkgs.nixlore.dev>
In-Reply-To: <470147.patch.1daa63c6d381@nixpkgs.nixlore.dev>
References: <470147@nixpkgs.nixlore.dev> <470147.patch.1daa63c6d381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470147#discussion_r2641677741
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/readme.md b/pkgs/applications/editors/jetbrains/readme.md
> @@ -3,26 +3,37 @@ The jdk is in `pkgs/development/compilers/jetbrains-jdk`.
> [...]
> +  # "Single JAR file" plugin
> +  fetchurl
> +  {
> +    executable = true;
> +    url = "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar";
> +    hash = "sha256-DobKZKokueqq0z75d2Fo3BD8mWX9+LpGdT9C7Eu2fHc=";
> +  }
> +```

Is it better to have one codeblock per example?

Nixfmt is also treating this as passing three arguments to `fetchzip`, so another reason to use separate codeblocks.

````suggestion
#### "Normal" plugin

```nix
fetchzip {
  url = "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip";
  hash = "sha256-JShheBoOBiWM9HubMUJvBn4H3DnWykvqPyrmetaCZiM=";
}
```

#### "Single JAR file" plugin

```nix
fetchurl {
  executable = true;
  url = "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar";
  hash = "sha256-DobKZKokueqq0z75d2Fo3BD8mWX9+LpGdT9C7Eu2fHc=";
}
```
````
