From: "pyrotek45" <pyrotek45@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: 9.0 -> 9.2
Date: Thu, 26 Feb 2026 01:40:39 +0000
Message-ID: <494059.c3963354011@nixpkgs.nixlore.dev>
In-Reply-To: <494059@nixpkgs.nixlore.dev>
References: <494059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494059#issuecomment-3963354011
X-GitHub-Login: pyrotek45
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon i linked the website for the download of the plugins, but yes normally if a plug is   not packaged via nix, it doesnt work, but mostly  because  of path issues. ardour seems to load any plug fine  as long as you tell it where the plugs are,  which is what ive done. i have a  simple .lv2 folder with a few lv2 plugins that ive set ardour to scan on launch. i  also  have this in  my  config which helps link all my  plugs to the folder as well 

```
  environment.variables = {
    DSSI_PATH   = "$HOME/.dssi:$HOME/.nix-profile/lib/dssi:/run/current-system/sw/lib/dssi";
    LADSPA_PATH = "$HOME/.ladspa:$HOME/.nix-profile/lib/ladspa:/run/current-system/sw/lib/ladspa";
    LV2_PATH    = "$HOME/.lv2:/run/current-system/sw/lib/lv2:$HOME/.nix-profile/lib/lv2:/$HOME/pyrotek45/.lv2";
    LXVST_PATH  = "$HOME/.lxvst:$HOME/.nix-profile/lib/lxvst:/run/current-system/sw/lib/lxvst";
    VST_PATH    = "$HOME/.vst:$HOME/.nix-profile/lib/vst:/run/current-system/sw/lib/vst";
    VST3_PATH   = "$HOME/.vst3:$HOME/.nix-profile/lib/vst3:/run/current-system/sw/lib/vst3";
  };
```

the  website  for the plug is here https://dsp56300.wordpress.com/je8086/

they also offer other emulations for synths  like the virus. therye very good btw ( but you need  the firmware to run them ) anyways, i just unpack the lv2 into the folder and tell ardour where to scan, it loads the plug but like ive mentioned  before, for  some reason,  the JE8086 doesnt load the  libGL unless i add  it to ardours path with  a wrapper.
