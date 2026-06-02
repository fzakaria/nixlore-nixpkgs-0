From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/programs/ssh: unable to use libykcs11.so or opensc-pkcs11.so since NixOS 26.05
Date: Tue, 02 Jun 2026 08:49:39 +0000
Message-ID: <526515.c4600533792@nixpkgs.nixlore.dev>
In-Reply-To: <526515@nixpkgs.nixlore.dev>
References: <526515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526515#issuecomment-4600533792
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, odd. The good news is that I don't think it's a general problem as it works on my machine (I'm on unstable but this isn't much different from 26.05). I'm using ssh-agent though. Could you try with ssh-agent? Something like that should set up the ssh-agent (adjust paths if necessary):

```sh
PKCS11_SO=$(readlink -f /run/current-system/sw/lib/pkcs11/opensc-pkcs11.so)
ssh-agent -a "$XDG_RUNTIME_DIR/ssh-agent" -P "$PKCS11_SO"
export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent"
ssh-add -s "$PKCS11_SO"
```
