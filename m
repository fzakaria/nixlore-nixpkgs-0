From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regclient: Remove usage of rec and with
Date: Sun, 19 Oct 2025 14:44:21 +0000
Message-ID: <453248.c3419721163@nixpkgs.nixlore.dev>
In-Reply-To: <453248@nixpkgs.nixlore.dev>
References: <453248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453248#issuecomment-3419721163
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think it would allow removing the `bins` variable, as it is used to set the outputs and the pass-through tests

Do you mean something like that? I'm not sure this is better, especially for readability, wdyt?
```nix
  postInstall = ''
    ${lib.toShellVar "bins" bins}
    for bin in "''${bins[@]}"; do
      binOut=''${!bin}
      mkdir -p $binOut/bin
      mv $out/bin/$bin $binOut/bin
  ''
  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    outputBin=$bin \
      installShellCompletion --cmd $bin \
        --bash <($binOut/bin/$bin completion bash) \
        --fish <($binOut/bin/$bin completion fish) \
        --zsh <($binOut/bin/$bin completion zsh)
  ''
  + ''
      lndir -silent $binOut $out
    done
  '';
```
(btw thank you for engaging, I appreciate it :) )
