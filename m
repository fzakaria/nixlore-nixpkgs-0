From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Wed, 16 Sep 2026 13:52:26 +0000
Message-ID: <563175.rc4026805781@nixpkgs.nixlore.dev>
In-Reply-To: <563175.patch.569e3181317d@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.patch.569e3181317d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4026805781
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
> @@ -41,170 +42,177 @@ let
> [...]
> -                exit 1
> -            fi
> +            local pkgNext
> +            for pkgNext in $(< "$file"); do
> +              findInputsOld "$pkgNext" "$var" "''${propagatedBuildInputsFiles[@]}"
> +            done
> +          done
> +        }

I find it a bit difficult to review the diff of this file.  IIRC, the initial implementation had a very clear diff.  Could you make the diff clear again?  If that's not possible, could you split this commit into two:

- the first one does the non-font-specific refactoring, such as moving `deps` into `let`
- the second one does font related things

(I know GitHub can "Hide whitespace".  But I still think it is valuable to have a clear diff.)
