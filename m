From: "redbeardymcgee" <redbeardymcgee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sunshine: bugs and settings limitations
Date: Tue, 28 Oct 2025 20:32:52 +0000
Message-ID: <433058.c3458369264@nixpkgs.nixlore.dev>
In-Reply-To: <433058@nixpkgs.nixlore.dev>
References: <433058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433058#issuecomment-3458369264
X-GitHub-Login: redbeardymcgee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot replicate your report that `applications.apps` doesn't work. For me, it produces the expected JSON file in the nix store, though it seems difficult to ensure that it is well-formed. Here is a working configuration, except that Steam's Big Picture mode never launches. ~~I also simply cannot understand why `way-displays` needs to be wrapped in `sh -c` to work. It may have something to do with the inner single-quotes but it **shouldn't** have an issue; everything is a valid string value in the JSON...~~

```nix
{
  services.sunshine = let
    asus = "ASUSTek COMPUTER INC VG27AQ3A T6LMAV005817";
  in {
    enable = true;
    autoStart = true;
    openFirewall = true;

    settings = {
      ## General
      global_prep_cmd =
        builtins.toJSON
        [
          {
            do = "riverctl focus-output DP-4";
          }
          {
            do = "riverctl set-focused-tags 256";
            undo = "riverctl set-focused-tags 1";
          }
          {
            do = ''sh -c "way-displays -d scale '${asus}'"'';
            undo = ''sh -c "way-displays -s scale '${asus}' 1.5"'';
          }
        ];


      ## Input
      back_button_timeout = 3000;

      ## Audio/Video
      output_name = 1;
    };

    applications = {
      apps = let
        res = width: height: refresh: [
          {
            do = ''sh -c "way-displays -s mode '${asus}' ${toString width} ${toString height} ${toString refresh}"'';
            undo = ''sh -c "way-displays -s mode '${asus}' 2560 1440 180"'';
          }
        ];
        bigPicture = ["setsid steam steam://open/bigpicture"];
      in [
        {
          name = "FHD";
          image = "desktop.png";
          prep-cmd = res 1920 1080 60;
          detached = bigPicture;
        }

        {
          name = "Deck";
          image = "steam.png";
          prep-cmd = res 1280 800 60;
          detached = bigPicture;
        }
      ];
    };
  };
}
```

Have you tried setting `settings.file_apps` to some path in a writable directory, if you want to edit your `apps.json` through the web UI? I haven't tested this yet, but when `applications.apps` is not set then `sunshine.conf` does not include the config key at all. This may suggest that there is no valid `apps.json` file to use perhaps.

EDIT: I have iterated this config along the way, but the substance is identical. Major difference is using `builtins.toJSON` now instead of inlining JSON as a string value.
