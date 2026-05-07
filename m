From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-copilot-cli: broken keychain support
Date: Thu, 07 May 2026 11:56:07 +0000
Message-ID: <516899.c4396876987@nixpkgs.nixlore.dev>
In-Reply-To: <516899@nixpkgs.nixlore.dev>
References: <516899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516899#issuecomment-4396876987
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe somehow related to [#420969](https://github.com/NixOS/nixpkgs/issues/420969)

@sigasigasiga Use `strace` to check if the program tries to load `libsecret*.so*` and fails to do so.

If yes, very likely it's the same issue that that needs to be on `LD_LIBRARY_PATH`. None of your

```
home.packages = with pkgs; [
  libsecret
  github-copilot-cli
]
```

```
services.gnome.gnome-keyring.enable = true;
programs.seahorse.enable = true;
```

achieve that.
