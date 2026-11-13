From: "sgmedev" <sgmedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dungeondraft: init at 1.2.0.1
Date: Fri, 13 Nov 2026 09:23:27 +0000
Message-ID: <584193.rc4561656678@nixpkgs.nixlore.dev>
In-Reply-To: <584193.rc4528666280@nixpkgs.nixlore.dev>
References: <584193@nixpkgs.nixlore.dev> <584193.rc4528666280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584193#discussion_r4561656678
X-GitHub-Login: sgmedev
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

Thanks, when I separated the patchelf invocations I discovered that it works if I set the rpath before the interpreter but not the other way around which is interesting, switching to `patchelfUnstable` or having both the interpreter and rpath on the same invocation didn't work. I did, however, need to enable `dontPatchELF` so that it doesn't shrink away the audio packages and udev which feels a bit less than ideal but I guess it shouldn't be too much of a problem for a package of this size unless you know a better way?

Also, does `patchelf` and `makeWrapper` belong in the install phase or the fixup phase? I know you suggested merging them together in another comment but that I'm assuming was also assuming a switch to `autoPatchelfHook`, so I'm just wondering where the line is between the phases and whether I should split them again since I'm manually using `patchelf` now.
