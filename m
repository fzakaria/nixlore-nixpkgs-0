From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neolight: init at 1.4.0
Date: Fri, 22 Aug 2025 18:52:39 +0000
Message-ID: <434361.r3145444513@nixpkgs.nixlore.dev>
In-Reply-To: <434361@nixpkgs.nixlore.dev>
References: <434361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434361#pullrequestreview-3145444513
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Apparently it's not passing the xkb-validate test:
```
xkb-validated> 
xkb-validated> The value `neolight' for keyboard layout is invalid.
xkb-validated> 
xkb-validated> Please check the definition in `services.xserver.xkb.layout'.
xkb-validated> 
xkb-validated> Detailed XKB compiler errors:
xkb-validated> 
xkb-validated>     [XKB-338] Couldn't find file "symbols/neolight" in include paths
xkb-validated>     [XKB-338] 1 include paths searched:
xkb-validated>     [XKB-338]    /nix/store/24j9amj85jw3mwb7551nx3b4bnxcl81z-xkeyboard-config-2.45/etc/X11/xkb
xkb-validated>     [XKB-338] 3 include paths could not be added:
xkb-validated>     [XKB-338]    /homeless-shelter/.config/xkb
xkb-validated>     [XKB-338]    /homeless-shelter/.xkb
xkb-validated>     [XKB-338]    /etc/xkb
xkb-validated>     [XKB-769] Abandoning symbols file "(unnamed map)"
xkb-validated>     Failed to compile xkb_symbols
xkb-validated>     [XKB-822] Failed to compile keymap
xkb-validated> 
```


I tested with:
```
services.xserver.xkb.layout = "neolight";
services.xserver.xkb.neolight.enable = true;
```
and
```
services.xserver.xkb.layout = "us";
services.xserver.xkb.options = "neolight";
services.xserver.xkb.neolight.enable = true;
```
Neither is working.

The path /nix/store/24j9amj85jw3mwb7551nx3b4bnxcl81z-xkeyboard-config-2.45 seems to be the original xkeyboardconfig package, the custom package is not being installed correctly.
