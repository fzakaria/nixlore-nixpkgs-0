From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: add wrapper helper
Date: Sun, 31 Aug 2025 23:17:35 +0000
Message-ID: <438728.rc2312668951@nixpkgs.nixlore.dev>
In-Reply-To: <438728.patch.084df7a420e6@nixpkgs.nixlore.dev>
References: <438728@nixpkgs.nixlore.dev> <438728.patch.084df7a420e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438728#discussion_r2312668951
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -19,25 +24,40 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +      version = testers.testVersion {
> +        package = finalAttrs.finalPackage;
> +        command = "XDG_DATA_HOME=$TMPDIR tv --version";
> +      };
> +      wrapper = finalAttrs.finalPackage.withPackages (pkgs: [
> +        pkgs.fd
> +        pkgs.git
> +      ]);

```suggestion
      wrapper = testerts.testVersion {
        package = finalAttrs.finalPackage.withPackages (pkgs: [
          pkgs.fd
          pkgs.git
        ]);
        command = "XDG_DATA_HOME=$TMPDIR tv --version";
      };
```
This lets ensure the wrapper itself doesn't prevent `tv` from functioning (say with bad flags, for example)
