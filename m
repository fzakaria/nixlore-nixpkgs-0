From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `hyprlandPlugins.hyprspace`
Date: Thu, 18 Sep 2025 11:33:56 +0000
Message-ID: <443989.c3306968993@nixpkgs.nixlore.dev>
In-Reply-To: <443989@nixpkgs.nixlore.dev>
References: <443989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443989#issuecomment-3306968993
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The plugin is currently incompatible with the latest Hyprland release, which is a documented issue: https://github.com/KZDKM/Hyprspace/issues/198 and https://github.com/KZDKM/Hyprspace/issues/199. Applying the following patch:
```nix
postPatch = ''
  substituteInPlace src/Globals.hpp \
    --replace-fail "<hyprland/src/managers/AnimationManager.hpp>" "<hyprland/src/managers/animation/AnimationManager.hpp>"
'';
```
does allow the build to succeed, but introduces graphical issues. (as explained in https://github.com/KZDKM/Hyprspace/issues/198#issuecomment-3285332576)
