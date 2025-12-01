From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bugwarrior: migrate to by-name
Date: Mon, 01 Dec 2025 17:31:57 +0000
Message-ID: <466887.rc2578003011@nixpkgs.nixlore.dev>
In-Reply-To: <466887.patch.bf1e253c1922@nixpkgs.nixlore.dev>
References: <466887@nixpkgs.nixlore.dev> <466887.patch.bf1e253c1922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466887#discussion_r2578003011
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bugwarrior/package.nix b/pkgs/by-name/bu/bugwarrior/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-blTKtNfhTZyJHwIOq1P7HjtEmNnz/bL6dWr402veNm4=";
> +  };
> +
> +  build-system = [ python3Packages.setuptools ];
> +
> +  dependencies = [
> +    python3Packages.setuptools

`setuptools` is included in both `build-system` and `dependencies`, but it should typically only be in `build-system`. Including it in dependencies is only necessary if the application imports setuptools at runtime, which is uncommon. Consider removing it from the `dependencies` list.
```suggestion

```
