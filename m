From: "DirectXMan12" <DirectXMan12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [roon-server] we're gonna need a change to our installPhase when 2.71.1684 or above lands in stable
Date: Sat, 15 Aug 2026 05:20:29 +0000
Message-ID: <552889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552889
X-GitHub-Login: DirectXMan12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

heya, your friendly neighborhood "runs roon early access on nixos and trips over every roon layout change" user here.

roon 1.71.1684 (i _think_ 1.71.1679 actually, but i haven't tested with that) switches file layout to all-in-one binaries, moving away from having a shared dotnet installation, which in turn breaks our `installPhase` binary wrapping.

after checking out what's going on in the new tarballs, i've put this together, which seems to work fine. i'll report back if there's any issues, and if desired i can put together a pr when the relevant roon version lands on main, but i wanted to stick this here before i forget/in case someone else trips over it.

```nix
installPhase =
  let 
    wrapBin = binPath: ''
      (
        binDir="$(dirname "${binPath}")"
        binName="$(basename "${binPath}")"
        actualBin="$binDir/$binName.exe"

        rm "${binPath}"
        makeWrapper "$actualBin" "${binPath}" \
          --argv0 "$binName" \
          --prefix LD_LIBRARY_PATH : "${
            lib.makeLibraryPath (with pkgs; [
              alsa-lib
              icu66
              ffmpeg
              openssl
            ])
          }" \
          --prefix PATH : "$binDir" \
          --prefix PATH : "${
            lib.makeBinPath (with pkgs; [
              alsa-utils
              cifs-utils
              ffmpeg
            ])
          }" \
          --chdir "$binDir"
      )

    '';
  in
    ''
      runHook preInstall
      mkdir -p $out
      mv * $out
      rm $out/check.sh
      rm $out/start.sh
      rm $out/VERSION

      ${wrapBin "$out/Appliance/RAATServer"}
      ${wrapBin "$out/Appliance/RoonAppliance"}
      ${wrapBin "$out/Server/RoonServer"}

      mkdir -p $out/bin
      makeWrapper "$out/Server/RoonServer" "$out/bin/RoonServer" --chdir "$out"

      runHook postInstall
    '';
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/552889
