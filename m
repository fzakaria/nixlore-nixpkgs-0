From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flood-for-transmission: config file doesn't exist
Date: Sat, 04 Oct 2025 22:31:29 +0000
Message-ID: <448559.c3368579780@nixpkgs.nixlore.dev>
In-Reply-To: <448559@nixpkgs.nixlore.dev>
References: <448559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448559#issuecomment-3368579780
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > As a workaround [#371241](https://github.com/NixOS/nixpkgs/pull/371241) adds an input attribute to set the configuration at build-time (though it's still hardcoded to the build-time value). It would be ideal if we could persist the config somewhere outside of the derivation (maybe under `/var/lib/transmission/`)?
> 
> The location was what I was confused about as well. Can we leverage `services.transmission.home` and just place it there?

I'm not sure if we can refer to the NixOS configuration in a package, but we could add an derivation argument to specify a symlinked path:

```
# To use this package, use: `services.transmission.webHome = pkgs.flood-for-transmission;`
# To persist config changes in the web UI, override configPath:
# ```nix
# services.transmission.webHome = pkgs.flood-for-transmission.override {
#   configPath = "${config.services.transmission.home}/.config/transmission-daemon/flood.json".
# };
# ```
{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
  configPath ? null,
  nix-update-script,
}:

buildNpmPackage (finalAttrs: {
  pname = "flood-for-transmission";
  version = "2025-07-19T10-51-22";

  src = fetchFromGitHub {
    owner = "johman10";
    repo = "flood-for-transmission";
    tag = finalAttrs.version;
    hash = "sha256-2oHEVvZZcxH9RBKreaiwFKp7Iu5ijYdpXdgVknCxwKw=";
  };

  npmDepsHash = "sha256-IUdsUGsm6yAbXqf4UGkz1VPa366TnWsTakkbywbLeTU=";

  installPhase = ''
    runHook preInstall

    cp -r public $out
    rm $out/config.json.defaults

    runHook postInstall
  '';

  postInstall = lib.optionalString (configPath != null) ''
    ln -s ${configPath} $out/config.json
  '';

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Flood clone for Transmission";
    homepage = "https://github.com/johman10/flood-for-transmission";
    downloadPage = "https://github.com/johman10/flood-for-transmission/releases";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ al3xtjames ];
    platforms = lib.platforms.all;
  };
})
```

This works, but unfortunately it's less useful than I thought: the config file isn't used to persist settings, it's only used to load them at startup. Saving settings in Flood only writes them to the browser's local storage. You should see your modifications disappear if you clear local storage for Flood (under Storage > Local Storage in Firefox's developer tools or Application > Local storage in Chrome's). I'm not sure if this is much better than https://github.com/NixOS/nixpkgs/pull/371241 due to the lack of persistence.
