From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: bcachefs-tools
Date: Fri, 23 Oct 2026 13:28:13 +0000
Message-ID: <458071.c6365998774@nixpkgs.nixlore.dev>
In-Reply-To: <458071@nixpkgs.nixlore.dev>
References: <458071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458071#issuecomment-6365998774
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not `bcachefs` specific. I don't think it's specific to shell completion either, just that seems to trigger it most often.

I did manage to create a reproduction of the issue without needing to re-compile anything:
```shell
nix-shell -I nixpkgs=channel:nixos-25.05 -p bcachefs-tools patchelf installShellFiles --run '
  out=$(mktemp -d)
  install -D "$(command -v bcachefs)" $out/sbin/bcachefs
  patchelf --add-rpath $out/lib $out/sbin/bcachefs

  # postInstall
  installShellCompletion --cmd bcachefs \
    --bash <($out/sbin/bcachefs completions bash) \
    --zsh  <($out/sbin/bcachefs completions zsh) \
    --fish <($out/sbin/bcachefs completions fish)

  # fixupPhase
  patchelf --shrink-rpath $out/sbin/bcachefs
'
```
This triggers the `patchelf: open: Text file busy` issue every time for me.
