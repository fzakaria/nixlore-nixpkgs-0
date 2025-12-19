From: "SUPERCILEX" <SUPERCILEX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringboard: 0.12.2-unstable-2025-09-23 -> 0.13.2-unstable-2025-12-19
Date: Fri, 19 Dec 2025 23:38:49 +0000
Message-ID: <472514.rc2636588533@nixpkgs.nixlore.dev>
In-Reply-To: <472514.rc2636457041@nixpkgs.nixlore.dev>
References: <472514@nixpkgs.nixlore.dev> <472514.rc2636457041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472514#discussion_r2636588533
X-GitHub-Login: SUPERCILEX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringboard/package.nix b/pkgs/by-name/ri/ringboard/package.nix

Oh right sorry you have the full path to the binary. I think it should just be this then (no need for the echo I think):
```
sed -i "s|Exec=ringboard-egui|Exec=$out/bin/ringboard-egui toggle|g" $out/share/applications/ringboard-egui.desktop
```

The comment still applies: that script is still used, it was just translated to rust code to make it easier to use.
