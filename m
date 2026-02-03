From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: add --enforce-priority option
Date: Tue, 03 Feb 2026 08:41:10 +0000
Message-ID: <485705.rc2757908045@nixpkgs.nixlore.dev>
In-Reply-To: <485705.rc2753636866@nixpkgs.nixlore.dev>
References: <485705@nixpkgs.nixlore.dev> <485705.rc2753636866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485705#discussion_r2757908045
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
> @@ -401,13 +409,16 @@ def auto_patchelf(
> [...]
> +        if dep.priority <= enforce_priority:
> +            for pattern in ignore_missing:
> +                if fnmatch(dep.name.name, pattern):
> +                    print(f"warn: auto-patchelf ignoring missing {dep.name} {dep.priority.name} by {dep.file}")
> +                    break
> +            else:
> +                print(f"error: auto-patchelf could not satisfy dependency {dep.name} {dep.priority.name} by {dep.file}")
> +                failure = True

I went ahead and just switched this to use `IgnoredDependency`, and updated that class to use the output format of this. As for the "{dep} should expand to a viable representation by itself" thing, I feel like that's something that might be better addressed in #485011, since that one's more closely related to how the `Dependency` class names itself.
