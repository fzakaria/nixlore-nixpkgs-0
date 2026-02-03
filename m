From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: starsector: discussion about settings.json
Date: Tue, 03 Feb 2026 23:27:38 +0000
Message-ID: <486751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486751
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! Starsector has a special settings file "settings.json" that has a lot of useful options, such as the option to force a specific resolution (it would be useful for me bacause I have two monitors, and starsector reads the possible resolutions from the wrong one). 

However, in the nixpkgs version, this file is part of the derivation in `/nix/store/.....-starsector-.../share/starsector/data/config/settings.json`, thus impossible to edit.

I tried scratching a basic PR to allow settings to be passed as a derivation argument but I hit into some issues: The JSON used by starsector is far from standard. Not only it has comments, it also has java-style floats, with the 'f' suffix. So, I was not able to process into a nix attrset that could be modified and then converted back into a new `settings.json` file. I tried using some external tools such as `jq` and `hjson`, but the floats just break them.

Here is my non-functional code to illustrate the idea:
```nix
  installPhase =
    let
      sanitesedSettings = runCommandLocal "settings.json" { } ''
          # Filtering could happen here too
         cp "${src}/data/config/settings.json" $out
      '';

      defaultSettings = lib.pipe sanitesedSettings [
        builtins.readFile
        (s: lib.splitString "\r\n" s)
        (ss: lib.filter (s: (builtins.match "^[[:space:]]*#.*$" s) == null) ss) # Delete comment lines
        lib.concatLines
        builtins.fromJSON # errors here because it is not valid JSON
      ];

      # The idea would be to merge the defaultSettings above with a settings argument passed to the derivation
      settingsFile = writeText "settings.json" (builtins.toJSON (defaultSettings // settings));
    in
    '' ... '';

```

Have any of you thought about this? Do you have any ideas?

Pinging my fellow starsector maintaners: @bbigras @sigmasquadron

---
GitHub: https://github.com/NixOS/nixpkgs/issues/486751
