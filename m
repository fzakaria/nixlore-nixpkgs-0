From: "skyrina" <skyrina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaak: 2025.1.2 -> 2025.6.1
Date: Thu, 23 Oct 2025 07:33:34 +0000
Message-ID: <452278.c3435543117@nixpkgs.nixlore.dev>
In-Reply-To: <452278@nixpkgs.nixlore.dev>
References: <452278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452278#issuecomment-3435543117
X-GitHub-Login: skyrina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, i seem to still have issues with getting it to display correctly
the text appears, but none of the icons do
https://github.com/user-attachments/assets/531d79be-d685-4f42-a4e8-dcaabe3fee6e
nothing obvious in logs, no errors or anything
if it matters, i'm running kde plasma on nixos-unstable

**edit:** this seems to have fixed it, maybe we should add this into the package
```nix
(yaak.overrideAttrs (old: {
  buildInputs = old.buildInputs ++ [pkgs.adwaita-icon-theme];
}))
```
edit 2: nevermind..? that only fixes it when running yaak-app from inside vscode terminal
