From: "kuglimon" <kuglimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: fails to launch
Date: Tue, 09 Jun 2026 16:05:19 +0000
Message-ID: <523427.c4661644724@nixpkgs.nixlore.dev>
In-Reply-To: <523427@nixpkgs.nixlore.dev>
References: <523427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523427#issuecomment-4661644724
X-GitHub-Login: kuglimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reporting that the fix is working but Hyprland is broken, yet again, as stated in previous comments. The fix is not in 0.55.2 and thus not in unstable. Just override the package to get the fix now:

```nix
programs.hyprland = {
  enable = true;
  package = pkgs.hyprland.overrideAttrs (old: rec {
    version = "0.55.3";
    src = pkgs.fetchFromGitHub {
      owner = "hyprwm";
      repo = "Hyprland";
      rev = "v${version}";
      hash = "sha256-g3kzroSoipkMXv5wJWVYQDL+gI1qRJ7UhOrUzyTk9Zs=";
      fetchSubmodules = true;
    };
  });
};

```
