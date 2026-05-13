From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: cannot use custom updater endpoints
Date: Wed, 13 May 2026 23:27:03 +0000
Message-ID: <519923.c4445976418@nixpkgs.nixlore.dev>
In-Reply-To: <519923@nixpkgs.nixlore.dev>
References: <519923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519923#issuecomment-4445976418
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fxzzi Could you try using this discord override and let me know if "solves" it for you?

```nix
(pkgs.discord.overrideAttrs (old: {
  nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkgs.asar ];

  postInstall = (old.postInstall or "") + ''
    asar extract "$out/opt/Discord/resources/app.asar" app.asar.unpacked

    substituteInPlace app.asar.unpacked/bundle.js \
      --replace-fail \
        'if(bootstrapConstants.USE_NEW_UPDATER&&!isStandaloneModules&&tryInitUpdater(buildInfo,bootstrapConstants.NEW_UPDATE_ENDPOINT,bootstrapConstants.USE_RUST_BSPATCH))' \
        'if(bootstrapConstants.USE_NEW_UPDATER&&!isStandaloneModules&&(!settings?.get("SKIP_HOST_UPDATE")||bootstrapConstants.NEW_UPDATE_ENDPOINT!=="https://updates.discord.com/")&&tryInitUpdater(buildInfo,bootstrapConstants.NEW_UPDATE_ENDPOINT,bootstrapConstants.USE_RUST_BSPATCH))' \
      --replace-fail \
        'let paths=__webpack_require__(7215),rootPath=paths.getRootPath(),userDataPath=paths.getUserData();if(null==rootPath)return!1;' \
        'let paths=__webpack_require__(7215),rootPath=paths.getRootPath()??(repositoryUrl!=="https://updates.discord.com/"?paths.getUserData():null),userDataPath=paths.getUserData();if(null==rootPath)return!1;' \
      --replace-fail \
        'await newUpdater.startCurrentVersion(queryOptions)' \
        'await newUpdater.startCurrentVersion(queryOptions,{allowObsoleteHost:bootstrapConstants.NEW_UPDATE_ENDPOINT!=="https://updates.discord.com/"&&__webpack_require__(9122).getSettings()?.get("SKIP_HOST_UPDATE")})'

    rm "$out/opt/Discord/resources/app.asar"
    asar pack app.asar.unpacked "$out/opt/Discord/resources/app.asar"
    rm -rf app.asar.unpacked
  '';
}))
```
