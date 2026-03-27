From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Fri, 27 Mar 2026 07:36:03 +0000
Message-ID: <503451.rc2999457267@nixpkgs.nixlore.dev>
In-Reply-To: <503451@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#discussion_r2999457267
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwig-studio6-unwrapped/package.nix b/pkgs/by-name/bi/bitwig-studio6-unwrapped/package.nix
> @@ -0,0 +1,146 @@
> [...]
> +        --prefix PATH : "${lib.makeBinPath [ ffmpeg ]}" \
> +        --suffix PATH : "${lib.makeBinPath [ xdg-utils ]}" \
> +        --suffix LD_LIBRARY_PATH : "${lib.strings.makeLibraryPath finalAttrs.buildInputs}"
> +    done
> +
> +    find $out -type f -executable -name 'jspawnhelper' | \
> +    while IFS= read -r f ; do
> +      patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $f

Should this be `stdenv.hostPlatform.cc` instead?  I'm worried about the cross builds here.
