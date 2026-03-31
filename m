From: "eleinah" <eleinah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Tue, 31 Mar 2026 17:01:00 +0000
Message-ID: <503451.rc3017156132@nixpkgs.nixlore.dev>
In-Reply-To: <503451.rc3005410967@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev> <503451.rc3005410967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#discussion_r3017156132
X-GitHub-Login: eleinah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwig-studio6-unwrapped/package.nix b/pkgs/by-name/bi/bitwig-studio6-unwrapped/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +    while IFS= read -r f ; do
> +      patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $f
> +      # make xdg-open overrideable at runtime
> +      wrapProgram $f \
> +        "''${gappsWrapperArgs[@]}" \
> +        --prefix PATH : "${lib.makeBinPath [ ffmpeg ]}" \
> +        --suffix PATH : "${lib.makeBinPath [ xdg-utils ]}" \
> +        --suffix LD_LIBRARY_PATH : "${lib.strings.makeLibraryPath finalAttrs.buildInputs}"

I implemented `autoPatchelfHook` today and that seems to be working well; I messed around with a project ~~and functionality was 1:1 as far as I could tell.~~ - I addressed this in a more recent comment
