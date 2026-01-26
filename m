From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] auto-patchelf: add --structured-logs feature, add test
Date: Mon, 26 Jan 2026 08:25:54 +0000
Message-ID: <483740.rc2726710469@nixpkgs.nixlore.dev>
In-Reply-To: <483740.patch.c45f0081875e@nixpkgs.nixlore.dev>
References: <483740@nixpkgs.nixlore.dev> <483740.patch.c45f0081875e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483740#discussion_r2726710469
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
> @@ -393,20 +450,23 @@ def auto_patchelf(
> [...]
> -                print(f"warn: auto-patchelf ignoring missing {dep.name} wanted by {dep.file}")
> +                if not logger.structured:
> +                    print(f"warn: auto-patchelf ignoring missing {dep.name} wanted by {dep.file}")
>                  break
>          else:
> -            print(f"error: auto-patchelf could not satisfy dependency {dep.name} wanted by {dep.file}")
> +            if not logger.structured:
> +                print(f"error: auto-patchelf could not satisfy dependency {dep.name} wanted by {dep.file}")

I think these two deserve to be logged, although I understand this pertains to `Dependency` in some sense.

Ideally, refactor so that `Dependency` takes an `ignored` field populated with the result of this fnmatch() call.

Alternatively, emit a `Supressed` or `Ignored` event here Because otherwise the structured log is blind to the `ignore_missing` logic. Add the pattern that caused the dep to be ignored in the struct.
The `error: auto-patchelf could not satisfy dependency` can be left as a simple trace, as it is assumed to fail on missing deps by default.
