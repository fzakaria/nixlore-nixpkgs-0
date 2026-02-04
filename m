From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Wed, 04 Feb 2026 21:18:07 +0000
Message-ID: <487045.rc2766015940@nixpkgs.nixlore.dev>
In-Reply-To: <487045.patch.e8c64222118d@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.patch.e8c64222118d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2766015940
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millennium/millennium-32.nix b/pkgs/by-name/mi/millennium/millennium-32.nix
> @@ -0,0 +1,142 @@
> [...]
> +  fetchFromGitHub,
> +
> +  sourcesJson ? ./sources.json,
> +  inputs ? builtins.mapAttrs (name: info: fetchFromGitHub info) (lib.importJSON sourcesJson),
> +
> +  millennium-shims ? callPackage ./shims.nix { inherit (inputs) millennium-src; },
> +  millennium-frontend ? callPackage ./frontend.nix { inherit (inputs) millennium-src; },
> +  millennium-python ? callPackage ./python.nix { },

The millennium-shims, millennium-frontend, and millennium-python parameters have default values that call callPackage, but they're already passed in from package.nix where they're also computed using callPackage. This means the default values here will never be used, making them dead code. Consider removing the default value assignments (the `? callPackage ...` parts) since these are always provided by package.nix, or document why this redundancy exists.
```suggestion
  millennium-shims,
  millennium-frontend,
  millennium-python,
```
