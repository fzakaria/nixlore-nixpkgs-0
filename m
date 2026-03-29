From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR: Errors with 'Failed to create VAAPI encoder'
Date: Sun, 29 Mar 2026 14:23:19 +0000
Message-ID: <469740.c4150259348@nixpkgs.nixlore.dev>
In-Reply-To: <469740@nixpkgs.nixlore.dev>
References: <469740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469740#issuecomment-4150259348
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a comment here https://github.com/alvr-org/ALVR/issues/3134#issuecomment-4150232662 about the VAAPI error. This is not the cause of the crash AFAIK, but instead this https://github.com/alvr-org/ALVR/issues/3244 . I'm making a PR to change the ffmpeg version to version 7 instead, but we should really be using the patches as well. But that's a bigger task. 

Changing ffmpeg version won't fix the shutdown/crash on AMD GPUs, but it will remove the vaapi error. I've made a small override just by doing something like this:

```nix
  programs.alvr = {
    enable = true;

    package = (pkgs.alvr.override { ffmpeg = pkgs.ffmpeg_7; }).overrideAttrs (old: rec {
      postPatch = (old.postPatch or "") + ''
        substituteInPlace alvr/server_openvr/src/lib.rs \
          --replace-fail \
          "let early_hmd_initialization = !dashboard_process_paths.is_empty();" \
          "let early_hmd_initialization = true;"
      '';
    });

    openFirewall = true;
  };
```
