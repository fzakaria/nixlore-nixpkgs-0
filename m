From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: ssh-agent doesn't work
Date: Wed, 21 Jan 2026 09:43:41 +0000
Message-ID: <481984.c3777124105@nixpkgs.nixlore.dev>
In-Reply-To: <481984@nixpkgs.nixlore.dev>
References: <481984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481984#issuecomment-3777124105
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can be fixed with this overlay

```nix
(final: prev: {
  cosmic-session = prev.cosmic-session.overrideAttrs (old: {
    postPatch = old.postPatch or "" + ''
      substituteInPlace data/start-cosmic --replace-fail \
        'export SSH_AUTH_SOCK="/run/user/$(id -u)/keyring/ssh"' \
        'export SSH_AUTH_SOCK="/run/user/$(id -u)/gcr/ssh"'
    '';
  });
})
```
