From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-doc2readme: init at 0.7.3
Date: Fri, 31 Oct 2025 16:15:47 +0000
Message-ID: <431108.rc2481979080@nixpkgs.nixlore.dev>
In-Reply-To: <431108.patch.0132554da70b@nixpkgs.nixlore.dev>
References: <431108@nixpkgs.nixlore.dev> <431108.patch.0132554da70b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431108#discussion_r2481979080
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-doc2readme/package.nix b/pkgs/by-name/ca/cargo-doc2readme/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    description = "Create a readme file containing the rustdoc comments from your code";
> +    longDescription = ''
> +      `cargo doc2readme` is a cargo subcommand to create a readme file
> +      to display on Codeberg, GitHub or crates.io, containing the
> +      rustdoc comments from your code.
> +    '';
> +    homepage = "https://codeberg.org/msrd0/cargo-doc2readme";
> +    changelog = "https://codeberg.org/msrd0/cargo-doc2readme/releases/tag/${finalAttrs.src.tag}";

```suggestion
    changelog = "https://codeberg.org/msrd0/cargo-doc2readme/releases/tag/${finalAttrs.version}";
```

I suggest avoiding the use of `finalAttrs.src` for `meta.changelog`.
If a package is overridden with a different `src` structure, the reference might fail, potentially causing the following error:

```console
> nix eval .#pname.meta.changelog
...
       error: cannot coerce null to a string: null
```

ref: `https://github.com/NixOS/nixpkgs/pull/423741#discussion_r2194999365`
