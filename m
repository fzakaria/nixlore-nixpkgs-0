From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: Fix ignore-missing for dlopen with multiple sonames
Date: Mon, 02 Feb 2026 11:49:23 +0000
Message-ID: <485011.rc2753956579@nixpkgs.nixlore.dev>
In-Reply-To: <485011.patch.9a56f3adf125@nixpkgs.nixlore.dev>
References: <485011@nixpkgs.nixlore.dev> <485011.patch.9a56f3adf125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485011#discussion_r2753956579
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
> @@ -402,7 +403,7 @@ def auto_patchelf(
>      failure = False
>      for dep in missing:
>          for pattern in ignore_missing:
> -            if fnmatch(dep.name.name, pattern):
> +            if any(fnmatch(candidate.name, pattern) for candidate in dep.candidates):
>                  print(f"warn: auto-patchelf ignoring missing {dep.name} wanted by {dep.file}")
>                  break

I agree with the ignore logic here. Ignoring any of the names should ignore the whole `any(libGL.so.1, libOpenGL.so.0)`. 

But the code becomes so convoluted I would rather have this function moved into Dependency itself.
Ending-up with `if dep.matches(pattern):`
