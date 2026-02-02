From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: add --enforce-priority option
Date: Mon, 02 Feb 2026 10:29:19 +0000
Message-ID: <485705.rc2753636866@nixpkgs.nixlore.dev>
In-Reply-To: <485705.patch.376bbe767d50@nixpkgs.nixlore.dev>
References: <485705@nixpkgs.nixlore.dev> <485705.patch.376bbe767d50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485705#discussion_r2753636866
X-GitHub-Login: layus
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

This is the most tricky part. I think {dep} should expand to a viable representation by itself. And all this code will conflict with the recently merged logging change to this script.
Could you rebase and integrate with the changes there ?
