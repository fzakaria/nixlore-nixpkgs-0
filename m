From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim: wrapper.nix doesn't check `share/applications` folder before handling
Date: Tue, 21 Apr 2026 11:14:05 +0000
Message-ID: <512052.c4288082309@nixpkgs.nixlore.dev>
In-Reply-To: <512052@nixpkgs.nixlore.dev>
References: <512052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512052#issuecomment-4288082309
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can remove the desktop file in the wrapper instead

```nix
let
  wrapped = pkgs.wrapNeovimUnstable pkgs.neovim-unwrapped { };
in
wrapped.overrideAttrs (old: {
  postBuild = old.postBuild + ''
    rm $out/share/applications/nvim.desktop
  '';
})
```

I am not familiar with NixVim, so I don't know how you do that there
