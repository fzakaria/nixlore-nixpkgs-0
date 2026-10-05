From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: can pkgs.formats return a string instead of derivation ?
Date: Mon, 05 Oct 2026 23:58:29 +0000
Message-ID: <570674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570674
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a number of case I would prefer pkgs.formats.generate to return a string instead of a derivation, for instance to concatenate an arbitrary user "extraConfig" (typical in nixpkgs and home-manager). To avoid IFD, we end up with "includes" that are less readable like in the avahi module
```
avahiDaemonConf = pkgs.concatText "avahi-daemon.conf" [
    (settingsFormat.generate "avahi-daemon.conf" settings)
    (pkgs.writeText "avahi-daemon-extra.conf" cfg.extraConfig)
  ];
```
or in hte home-manager generated meli config.toml:
```
include("/home/teto/home/config/meli/manual.toml")
include("/nix/store/kga3aarnphbm85nwi01zy1ski2j93rhk-meli-config"  # I would have preferred to dump the generated string here
```
I would be much happier without the last `pkgs.writeText` call at the end of the pipe (e.g pkgs/pkgs-lib/formats/ini/default.nix) :
```
      generate =
        name: value:
        pipe value [
          (maybeCoerceAllLists listToValue)
          (toINI (removeAttrs args ignoredArgs))
          (pkgs.writeText name)  ## < this line prevents me from getting the string :'(
        ];
```
I thought I could skip it by using `toINI` directly but turns out pkgs.formats contains a lot of cusotmizations for the various INI formats that are not easily replicable without fully duplicating the code  (or I missed some trick).

Of course, changing the type of `pkgs.formats.X.generate` is too hard but exposing a `generateText` or `generateString` and have `generate` just wrap it would be enough.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/570674
