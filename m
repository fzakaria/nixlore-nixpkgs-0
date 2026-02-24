From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksa: init at 2026.5.7.4397
Date: Tue, 24 Feb 2026 18:45:50 +0000
Message-ID: <492242.rc2848949273@nixpkgs.nixlore.dev>
In-Reply-To: <492242.patch.670a36178e0a@nixpkgs.nixlore.dev>
References: <492242@nixpkgs.nixlore.dev> <492242.patch.670a36178e0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492242#discussion_r2848949273
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/ksa/package.nix b/pkgs/by-name/ks/ksa/package.nix

```suggestion
  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin $out/share/ksa
    cp -a * $out/share/ksa

    makeBinaryWrapper "$out/share/ksa/KSA" "$out/bin/KSA" \
      --unset WAYLAND_DISPLAY \
      --unset WAYLAND_SOCKET \
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}" \
      --prefix VK_LAYER_PATH : "${vulkan-validation-layers}/share/vulkan/explicit_layer.d" \
      --prefix PATH : "${dotnet-runtime_10}" \
      --set DOTNET_ROOT "${dotnet-runtime_10}/share/dotnet" \
      --set DOTNET_ROOT_X64 "${dotnet-runtime_10}/share/dotnet" \
      --chdir $out/share/ksa

    runHook postInstall
  '';
```

Installing stuff into `$out` should be done in the install phase, not unpack phase (and a custom `unpackPhase` isn't necessary at all for a simple tarball). The resulting `$out` should also more-or-less have an FHS-like structure (https://discourse.nixos.org/t/list-and-role-of-all-special-folders-in-out/12292, though I couldn't find any "official" docs on this)

Also see e.g. the `teamspeak6-client` package:

https://github.com/NixOS/nixpkgs/blob/839b6aa3a1a7a39d9520935d728ca8261411c57f/pkgs/by-name/te/teamspeak6-client/package.nix#L98-L121
