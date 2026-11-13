From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dungeondraft: init at 1.2.0.1
Date: Fri, 13 Nov 2026 09:40:53 +0000
Message-ID: <584193.rc4561811680@nixpkgs.nixlore.dev>
In-Reply-To: <584193.rc4528666280@nixpkgs.nixlore.dev>
References: <584193@nixpkgs.nixlore.dev> <584193.rc4528666280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584193#discussion_r4561811680
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dungeondraft/package.nix b/pkgs/by-name/du/dungeondraft/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    makeWrapper $out/opt/Dungeondraft/Dungeondraft.x86_64 $out/bin/dungeondraft \
> +      --prefix PATH : ${lib.makeBinPath [ zenity ]} \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs}
> +
> +    substituteInPlace $out/share/applications/Dungeondraft.desktop \
> +      --replace-fail /opt/Dungeondraft/Dungeondraft.x86_64 $out/bin/dungeondraft \
> +      --replace-fail /opt/ $out/opt/
> +  '';

That the order matters is really interesting - seems to be a `patchelf` layout issue. Both changes make the file bigger and the layout you end up with depends on what moves first. This might imply that changes to patchelf or dungeondraft may break this later. Would be good to put a comment in there so that someone doesn't open a PR merging those back.

Regarding `dontPatchELF`: the shrink is the patchelf setup hook. It runs in `fixupOutputHooks` and removes anything that isn't in `DT_NEEDED`, and the audio libs, udev and GL get dlopened, so they go. `postFixup` runs after that hook, which is also why `autoPatchelfHook` uses `postFixupHooks`. If you move the two patchelf calls and the find to `postFixup`, the shrink still runs, but on the unpatched binary (which has no `rpaths` by default), and your rpath is set after it, so nothing strips it. Then you can drop `dontPatchELF`.

I'd keep copying, the desktop file and `makeWrapper` in `installPhase`, and put the `patchelf` bits in `postFixup`. My earlier suggestion to merge them assumed `autoPatchelfHook`, so yes, split them now.
