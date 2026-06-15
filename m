From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninjabrain-bot: init at 1.5.2
Date: Mon, 15 Jun 2026 01:35:41 +0000
Message-ID: <531299.c4703813421@nixpkgs.nixlore.dev>
In-Reply-To: <531299@nixpkgs.nixlore.dev>
References: <531299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531299#issuecomment-4703813421
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recommend building from source instead:

```nix
{
  lib,
  fetchFromGitHub,
  maven,
  makeWrapper,
  copyDesktopItems,
  makeDesktopItem,
  jre,
  libxkbcommon,
  libx11,
  libxt,
  nix-update-script,
}:

maven.buildMavenPackage rec {
  pname = "ninjabrain-bot";
  version = "1.5.2";

  src = fetchFromGitHub {
    owner = "Ninjabrain1";
    repo = "Ninjabrain-Bot";
    tag = version;
    hash = "sha256-uOUPho4UCZxeTtCU4XHJsTR6HuXAnKXd3jk/tSRd4Yc=";
  };

  # Skip GUI tests that require a display
  env.CI = "true";

  mvnFetchExtraArgs = {
    env.CI = "true";
  };

  mvnParameters = "assembly:single";
  mvnHash = "sha256-EZqijVMLPsZJUZA6pLL1Z5HqSeXSFo82XYRIazVweYw=";

  nativeBuildInputs = [
    makeWrapper
    copyDesktopItems
  ];

  installPhase = ''
    runHook preInstall

    install -Dm444 target/ninjabrainbot-${version}-jar-with-dependencies.jar $out/share/java/ninjabrain-bot.jar

    install -Dm644 src/main/resources/icon.png $out/share/icons/hicolor/256x256/apps/ninjabrain-bot.png

    makeWrapper ${lib.getExe jre} $out/bin/ninjabrain-bot \
      --add-flags "-jar $out/share/java/ninjabrain-bot.jar" \
      --prefix LD_LIBRARY_PATH : ${
        lib.makeLibraryPath [
          libxkbcommon
          libx11
          libxt
        ]
      }

    runHook postInstall
  '';

  desktopItems = [
    (makeDesktopItem {
      name = "ninjabrain-bot";
      desktopName = "Ninjabrain Bot";
      comment = "Stronghold calculator for Minecraft speedrunning";
      type = "Application";
      exec = "ninjabrain-bot";
      icon = "ninjabrain-bot";
      categories = [
        "Game"
        "Utility"
      ];
      keywords = [
        "minecraft"
        "speedrun"
        "stronghold"
        "mcsr"
      ];
    })
  ];

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Stronghold calculator for Minecraft speedrunning";
    homepage = "https://github.com/Ninjabrain1/Ninjabrain-Bot";
    changelog = "https://github.com/Ninjabrain1/Ninjabrain-Bot/releases/tag/${version}";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [
      nyxar77
      Misaka13514
    ];
    mainProgram = "ninjabrain-bot";
    platforms = lib.platforms.unix;
  };
}
```
