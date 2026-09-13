From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: godot-mono: allow overriding the dotnet version
Date: Sun, 13 Sep 2026 16:56:26 +0000
Message-ID: <562950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562950
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

trying to package rhythia for nixpkgs, which uses godot 4.6 (4.7 on the indev branch and in the next release) and dotnet 10.0 as per the readme: https://github.com/Rhythia/Client#prerequisites

those versions are currently incompatible in nixpkgs, as the package hardcodes dotnet 8_0 and 9_0: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/tools/godot/common.nix#L97-L98 with the only overridable dotnet-related argument being `dotnetCorePackages`

ideally I could use `godot_4_7-mono.override { dotnet-sdk = dotnetCorePackages.sdk_10_0; dotnet-runtime = dotnetCorePackages.runtime_10_0; }`, is that something we could do?

@corngood @shiryel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/562950
