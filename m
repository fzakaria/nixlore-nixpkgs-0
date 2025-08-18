From: "syudoer" <syudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Collision when combining torchWithCuda and torchvision
Date: Mon, 18 Aug 2025 13:57:17 +0000
Message-ID: <434738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434738
X-GitHub-Login: syudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks obvious if you know that `nixpkgs.config.cudaSupport` exists, but ChatGPT doesn't, so just to be in the internet:

If you wrote something like this
```nix
python3.withPackages(
    p: with p; [
      torchWithCuda
      torchvision
    ]
  )
```
and got something like this
```
building Nix...
building the system configuration...
these 4 derivations will be built: 
  /nix/store/n3s0znmahvly046r2j626g0dkyc5r8nn-python3-3.12.11-env.drv 
  /nix/store/3m6ws36mwxa8aj9jc63x36i4jqr4nvv0-user-environment.drv 
  /nix/store/8n4y5wljh754331h6zb5kgrkrzslqk6b-etc.drv
  /nix/store/2mn6n9qnfcs205qicq5bzlla5b83q0sl-nixos-system-nixos1-25.05.808338.ad7196ae55c2.drv
building '/nix/store/n3s0znmahvly046r2j626g0dkyc5r8nn-python3-3.12.11-env.drv'... 
error: collision between /nix/store/v1bkq59yxcf4ys3np121vpmb2abgnh72-python3.12-torch-2.7.0/bin/.torchfrtrace-wrapped' and /nix/store/hak2wlii059pgb4ws3ddj2ws9h8jx9sd-python3.12-torch-2.7.0/bin/.torchfrtrace-wrapped' 
error: builder for '/nix/store/n3s0znmahvly046r2j626g0dkyc5r8nn-python3-3.12.11-env.drv' failed with exit code 255 error: 1 dependencies of derivation '/nix/store/3m6ws36mwxa8aj9jc63x36i4jqr4nvv0-user-environment.drv' failed to build 
error: 1 dependencies of derivation '/nix/store/8n4y5wljh754331h6zb5kgrkrzslqk6b-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2mn6n9qnfcs205qicq5bzlla5b83q0sl-nixos-system-nixos1-25.05.808338.ad7196ae55c2.drv' failed to build
```


Don't search for torchvisionWithCuda or try overriding attributes of torchvision package suggested by the GPT, just add
```nix
nixpkgs.config.cudaSupport = true;
```
into your configuration.nix.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/434738
