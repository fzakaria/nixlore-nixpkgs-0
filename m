From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.codesettings-nvim: init at 1.5.3-unstable-2025-12-21
Date: Sun, 21 Dec 2025 15:22:09 +0000
Message-ID: <472890.r3601756974@nixpkgs.nixlore.dev>
In-Reply-To: <472890@nixpkgs.nixlore.dev>
References: <472890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472890#pullrequestreview-3601756974
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Build fails with

> E5108: Error executing lua ...1.5.3-unstable-2025-12-21/lua/codesettings/build/cli.lua:93: This module is a build CLI and should not be `require`d directly!

You should add this to the overrides.nix:

```nix
  codesettings-nvim = super.codesettings-nvim.overrideAttrs {
    # This module is a build CLI and should not be `require`d directly!
    nvimSkipModules = [ "codesettings.build.cli" ];
  };
```
