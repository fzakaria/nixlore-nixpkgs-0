From: "axunes" <axunes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quake-shareware: init at 1.06
Date: Sat, 21 Mar 2026 04:50:33 +0000
Message-ID: <501176.c4102276833@nixpkgs.nixlore.dev>
In-Reply-To: <501176@nixpkgs.nixlore.dev>
References: <501176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501176#issuecomment-4102276833
X-GitHub-Login: axunes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bit terrible but this is the draft:
```nix
{
  lib,
  libarchive,
  fetchurl,
  requireFile,
  stdenvNoCC,
  withRetail ? true,
}:

let
  pak0 = stdenvNoCC.mkDerivation {
    name = "pak0.pak";

    src = fetchurl {
      url = "https://github.com/Jason2Brownlee/QuakeOfficialArchive/raw/main/bin/quake106.zip";
      hash = "sha256-7GydNLGuAlKsAGYEW2YRp5GcKg14o6Ztk4eo9ZdVMjk=";
      meta.license = {
        url = "https://github.com/id-Software/Quake/raw/master/WinQuake/data/SLICNSE.TXT";
        free = false;
        redistributable = true;
      };
    };

    nativeBuildInputs = [ libarchive ];

    outputHash = "sha256-NanFXl5aKEoVmtKmLg6N7yPYKVYf4vVOtALbwKmpRq8=";

    unpackPhase = ''
      runHook preUnpack
      bsdtar xf "$src" resource.1
      bsdtar xf resource.1 ID1/PAK0.PAK
      runHook postUnpack
    '';

    dontBuild = true;

    installPhase = ''
      runHook preInstall
      cp ID1/PAK0.PAK "$out"
      runHook postInstall
    '';

    meta.license = lib.licenses.unfree;
  };

  pak1 = requireFile {
    name = "pak1.pak";
    hash = "sha256-lONVg27EK8Rk5MvnlM+3tRY8bvobzFdWIrs2R1vxzzA=";
    message = ''
      For the full version of Quake, you are required to source pak1.pak from any commercial release of the game.
      Add it to the nix store with nix store add-file pak1.pak.
    '';
  };
in
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "quake";
  version = "1.06";

  dontUnpack = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall
    install -Dm644 ${pak0} "$out/share/games/quake/id1/pak0.pak"
    ${lib.optionalString withRetail ''
      install -Dm644 ${pak1} "$out/share/games/quake/id1/pak1.pak"
    ''}
    runHook postInstall
  '';

  passthru = { inherit pak0 pak1; };

  meta = {
    description = if withRetail then "Quake episodes 1-4" else "Quake episode 1, shareware";
    longDescription = ''
      Data files for the original release of Quake.
      A Quake source port is required to play. Many source ports
      only check for game assets in the current working directory,
      so using the command line arguments `-basedir
      /run/current-system/sw/share/games/quake` may be necessary.
      Inside is the id1 directory which you can also symlink into
      a directory outside of the store to use with mods.
    '';
    homepage = "https://bethesda.net/en/game/quake";
    license = lib.licenses.unfree;
    maintainers = with lib.maintainers; [ axunes ];
  };
})
```
A quake package. Then  we would also have a quake-shareware package that just sets `withRetail` to `false`. Or vice versa, I can't decide what makes the most sense.
I looked into integration with the source ports and it seems like the best thing to do right now it just set the -basedir to our id1 in the source ports' .desktop files. I *think* that all our source ports currently don't do anything but throw an error when you open them from the desktop since they don't really look for the paks, and if you want to use mods you'd have to set -game somehow anyway. I think we should look at Quake Injector later on.
I was also debating whether to put the id1 directory at the root instead of in share/games and make it a fixed-output derivation, thinking it made slightly more sense, but that might be a little much. I was thinking the best reason to do that would be so that you can permanently symlink the id1 directory to your ~/.quakespasm directory for example and load it there alongside your mods. That's how I do it, at least. And if the hash of the output directory never changes, then in this situation there's no longer any reason to use /run/current-system/sw at all. But now that I think about it, you can just symlink the paks themselves so maybe it isn't really worth the trouble? And you *have* to symlink them individually if you want to put the cd audio music directory where the game can see it.
Sorry for rambling, it's late and I can't organize my thoughts so well.
