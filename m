From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-patchelf & patchelf: add options to generate relative RPATHs ($ORIGIN)
Date: Mon, 07 Sep 2026 08:20:56 +0000
Message-ID: <534339.rc3947813723@nixpkgs.nixlore.dev>
In-Reply-To: <534339.patch.4e50dd1ce882@nixpkgs.nixlore.dev>
References: <534339@nixpkgs.nixlore.dev> <534339.patch.4e50dd1ce882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534339#discussion_r3947813723
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/patchelf/setup-hook.sh b/pkgs/development/tools/misc/patchelf/setup-hook.sh
> @@ -16,5 +16,39 @@ patchELF() {
> [...]
> +                        rpath_entry="$r"
> +                    fi
> +
> +                    if [ -z "$new_rpath" ]; then
> +                        new_rpath="$rpath_entry"
> +                    else
> +                        new_rpath="$new_rpath:$rpath_entry"
> +                    fi

```suggestion
                    new_rpath=$new_rpath${new_rpath:+:}$rpath_entry
```
