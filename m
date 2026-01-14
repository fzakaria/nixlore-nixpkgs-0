From: "yuxqiu" <yuxqiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lowfi: looking for non-existent shared object on non NixOS
Date: Wed, 14 Jan 2026 06:36:06 +0000
Message-ID: <471445.c3748022147@nixpkgs.nixlore.dev>
In-Reply-To: <471445@nixpkgs.nixlore.dev>
References: <471445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471445#issuecomment-3748022147
X-GitHub-Login: yuxqiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested in [my dotfiles](https://github.com/yuxqiu/.dotfiles/blob/main/nix/modules/sound/lowfi/lowfi.nix). It appears that audio issues can be resolved by adding the following to the derivation:

```nix
postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
    wrapProgram $out/bin/lowfi \
      --set ALSA_PLUGIN_DIR "${alsa-plugins}/lib/alsa-lib"
  '';
```
