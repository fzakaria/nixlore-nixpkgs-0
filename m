From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] auto-patchelf: add --structured-logs feature, add test
Date: Tue, 27 Jan 2026 11:23:26 +0000
Message-ID: <483740.rc2731536167@nixpkgs.nixlore.dev>
In-Reply-To: <483740.rc2726710469@nixpkgs.nixlore.dev>
References: <483740@nixpkgs.nixlore.dev> <483740.rc2726710469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483740#discussion_r2731536167
X-GitHub-Login: flokli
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

The `Depencency` events are already logged by then, with `found=False, location=None`.
This happens inside the `auto_patchelf_file` function, which returns a list of dependencies.

This code here is only inspecting the  returned (concatenated) list of dependencies, and deciding whether to exit successfully or not.

I don't think we should somehow push the ignore logic deeper into the `auto_patchelf_file` function.

We can however introduce an additional event when skipping over unsatisfied dependencies, that's what I did now, PTAL.
