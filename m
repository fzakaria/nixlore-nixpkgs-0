From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jol: init at 0.17
Date: Fri, 08 Aug 2025 03:53:28 +0000
Message-ID: <431582.rc2261875390@nixpkgs.nixlore.dev>
In-Reply-To: <431582.patch.1b83b39faa7b@nixpkgs.nixlore.dev>
References: <431582@nixpkgs.nixlore.dev> <431582.patch.1b83b39faa7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431582#discussion_r2261875390
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/jol/package.nix b/pkgs/by-name/jo/jol/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    owner = "OpenJDK";
> +    repo = "jol";
> +    tag = version;
> +    hash = "sha256-ZJFuY2QYB8eUS3y3VRMGGwklCS93HHVkNe/dhyIx0SY=";
> +  };
> +
> +  mvnHash = "sha256-yQfiHlAZZgINGAYVlK5JflWX3d8Axtv1Ke89S7x86G4=";
> +

Sorry about this nitpick

```suggestion

  postPatch = ''
    substituteInPlace jol-cli/src/main/java/org/openjdk/jol/Main.java \
      --replace-fail 'Usage: jol-cli.jar' 'Usage: jol-cli'
  '';

```
