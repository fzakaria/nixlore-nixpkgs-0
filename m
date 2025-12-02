From: "YuanYuYuan" <YuanYuYuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: remove the unexpected key bindings
Date: Tue, 02 Dec 2025 19:25:11 +0000
Message-ID: <467061.c3603630893@nixpkgs.nixlore.dev>
In-Reply-To: <467061@nixpkgs.nixlore.dev>
References: <467061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467061#issuecomment-3603630893
X-GitHub-Login: YuanYuYuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Damn that's crazy. TBH I would patch it just to remove that part of the file.

This is my current workaround LOL.

```nix
    television = {
      enable = true;
      package = pkgs.television.overrideAttrs (old: {
        postPatch =
          (old.postPatch or "")
          + ''
            sed -i '/Bind custom keybindings/,$d' \
              television/utils/shell/completion.nu
          '';
      });
    };
```

@Aleksanaa, I believe this PR can be merged regardless of whether the upstream is fixed or not. The right position to configure this should be https://github.com/NixOS/nixpkgs/blob/2e6d423c8e213c1ade15c0fb26e0033809bdaf80/nixos/modules/programs/television.nix?plain=1#L28. (Although the Nushell part is missing XD)
