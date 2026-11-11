From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dungeondraft: init at 1.2.0.1
Date: Wed, 11 Nov 2026 09:14:03 +0000
Message-ID: <584193.rc4536015427@nixpkgs.nixlore.dev>
In-Reply-To: <584193.rc4528666280@nixpkgs.nixlore.dev>
References: <584193@nixpkgs.nixlore.dev> <584193.rc4528666280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584193#discussion_r4536015427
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

The hook rewrites the rpath as well. Can you try a few things?

1. Run what you have adding `--set-rpath ${lib.makeLibraryPath finalAttrs.buildInputs}` to the patchelf invocation
2. Run two separate patchelf invocations, one for the interpreter and one for the rpath one after another.
3. Instead of using patchelf, add patchelfUnstable to your inputs and replace the invocation with `${patchelfUnstable}/bin/patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} --set-rpath ${lib.makeLibraryPath finalAttrs.buildInputs} $out/share/dungeondraft/Dungeondraft.x86_64`

Let's see if any of them work?
