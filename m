From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] junit_4: init at 4.13.2
Date: Mon, 25 May 2026 09:09:44 +0000
Message-ID: <521970.rc3297177675@nixpkgs.nixlore.dev>
In-Reply-To: <521970.patch.d085d3d29186@nixpkgs.nixlore.dev>
References: <521970@nixpkgs.nixlore.dev> <521970.patch.d085d3d29186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521970#discussion_r3297177675
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/junit_4/package.nix b/pkgs/by-name/ju/junit_4/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +      substituteInPlace "$f" \
> +        --replace-fail $'import org.hamcrest.Factory;\n' "" \
> +        --replace-fail $'    @Factory\n    ' "    "
> +    done
> +
> +    # hamcrest 2.0+ changed everyItem return type from Matcher<Iterable<T>> to
> +    # Matcher<Iterable<? extends T>>; cast through Object to satisfy old signature
> +    patch -p1 < ${./0001-fix-everyItem-return-type-cast-for-hamcrest-2.patch}

use patches = [...]
