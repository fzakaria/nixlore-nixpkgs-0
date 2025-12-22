From: "backtail" <backtail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failures: many packages' src attribute have changed resulting in a mismatched hash
Date: Mon, 22 Dec 2025 09:50:00 +0000
Message-ID: <471498.c3681285034@nixpkgs.nixlore.dev>
In-Reply-To: <471498@nixpkgs.nixlore.dev>
References: <471498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471498#issuecomment-3681285034
X-GitHub-Login: backtail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm `ltspice` on the unstable channel:
```sh
$ nix-shell -p ltspice
these 2 derivations will be built:
  /nix/store/dnqwqdbpzr446aiibqsy2yl63a2xm9zp-LTspice64.msi.drv
  /nix/store/sczk3x4p342frph5axyczxp389vqgjjf-ltspice-26.0.0.drv
building '/nix/store/dnqwqdbpzr446aiibqsy2yl63a2xm9zp-LTspice64.msi.drv'...
structuredAttrs is enabled

trying https://web.archive.org/web/20251210201306/https://ltspice.analog.com/software/LTspice64.msi
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
100 131.8M   0 131.8M   0     0  2997k     0  --:--:--  0:00:45 --:--:--  6015k
error: hash mismatch in fixed-output derivation '/nix/store/dnqwqdbpzr446aiibqsy2yl63a2xm9zp-LTspice64.msi.drv':
         specified: sha256-fw4z9BlkMUR/z7u+wMx6S267jn8y+HzVgDkQ9rJTQ70=
            got:    sha256-r5P3kW/nDN99mbTklDrmegc3wfIoatmQC8HeAooemH8=
error: Cannot build '/nix/store/sczk3x4p342frph5axyczxp389vqgjjf-ltspice-26.0.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/75qy49n7hh2g5xg3z61d849j5dmn9nnw-ltspice-26.0.0
```

Should we contact the maintainers of the effected packages?
