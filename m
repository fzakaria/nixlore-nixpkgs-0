From: "akotro" <akotro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bichon: init at 0.3.7
Date: Fri, 27 Mar 2026 14:07:57 +0000
Message-ID: <485345.rc3001220382@nixpkgs.nixlore.dev>
In-Reply-To: <485345.patch.8a17a1cd0b24@nixpkgs.nixlore.dev>
References: <485345@nixpkgs.nixlore.dev> <485345.patch.8a17a1cd0b24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485345#discussion_r3001220382
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bichon/package.nix b/pkgs/by-name/bi/bichon/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +      git rev-parse --short HEAD > $out/COMMIT_HASH
> +      find "$out" -name .git -print0 | xargs -0 rm -rf
> +    '';
> +  };
> +
> +  patches = [
> +    ./build-script-commit-hash.patch
> +  ];

In my own version of this package I used a postPatch script to use the version as the GIT_HASH since as far as I can tell it isn't really used anywhere. Not sure if this goes against nixpkgs standard practices but it circumvents a lot of the complexity that dealing with git hash requires. It would completely remove the custom patch, `leaveDotGit` and `postFetch` logic.

```nix
postPatch = ''
  echo 'fn main() { println!("cargo:rustc-env=GIT_HASH=${finalAttrs.version}"); }' > build.rs
'';
```
