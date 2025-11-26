From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: reaper: Nixpkgs ReaPack (and SWS, partly) not seen by REAPER without symlinking to store
Date: Wed, 26 Nov 2025 21:15:00 +0000
Message-ID: <465318.c3583235242@nixpkgs.nixlore.dev>
In-Reply-To: <465318@nixpkgs.nixlore.dev>
References: <465318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465318#issuecomment-3583235242
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the report! There's two things going on here. One is that, REAPER only reads plugins from inside the derivation (or HOME), meaning that adding plugins to systemPackages will have no effect (this is not great, but is expected until a nicer interface for this is added to the reaper package). On more typical distributions like arch, these just get placed in /usr/lib, which works fine because it is writable by any package. On nixos, you have to override reaper to place those files inside of the derivation when it builds. (the much more straightforward solution is to use Home Manager, but I'll proceed with the case where you don't want to do that)

The general idea is something like 
```nix
(reaper.overrideAttrs (old: {
  postInstall = (old.postInstall or "") + ''
    ln -s ${reaper-reapack-extension}/UserPlugins/* $out/opt/REAPER/Plugins
    ln -s ${reaper-sws-extension}/UserPlugins/* $out/opt/REAPER/Plugins
    # and so on
  '';
}))
```

But! ReaPack is compiled such that it only behaves if it is being read from UserPlugins. This can be easily patched out, but even so, we still have one more issue. Once you patch ReaPack so that it will in fact load:

```nix
reaper-reapack-extension.overrideAttrs (old: {
  patches = old.patches ++ [
    (fetchpatch {
      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/reapack/-/raw/main/reapack-1.2.4.5-system_wide.patch";
      hash = "sha256-BUtzdr38/Xt5pQUoQgQTNCMnzxA/Zq5vaNkuxOHezRc=";
    })
  ];
});
```
 this is where we get into the outdated packages issue. ReaPack always installs the packages and extensions it manages into ~/.config/REAPER, so the system installed one is __still out-of-date__ and causes the warning to come up again on restart.  I've considered including the above patch in our ReaPack derivation, but until we have a nicer interface to manage plugins like this on a system level, I had decided it wasn't a huge priority. There's not a lot I can do about this, unfortunately. You can adjust your ReaPack settings to pin versions, though. This should mitigate the issue somewhat.

If you do want to use Home Manager, the config is a lot simpler (and doesn't require patching, because ReaPack expects ~/.config/REAPER already)

```nix
xdg.configFile."REAPER" = {
  source = pkgs.symlinkJoin {
    name = "reaper-userplugins";
    paths = with pkgs; [
      reaper-sws-extension
      reaper-reapack-extension
    ];
  };
  recursive = true;
};
```
At which point, you can either pin the extensions, or, if you wish, allow the extensions to update, which will correctly replace the nix version with the one managed by ReaPack, and no longer complain because you no longer have conflicting versions loaded from multiple places.
