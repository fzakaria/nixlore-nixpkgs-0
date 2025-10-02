From: "auscyber" <auscyber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] karabiner-elements: fix notarization for drivers, karabiner-dk: init at 6.2.0, kanata: Fix darwin drivers based on karabiner-elements, haskellPackages.kmonad: add output for darwinDriver
Date: Thu, 02 Oct 2025 11:07:14 +0000
Message-ID: <445407.c3360594878@nixpkgs.nixlore.dev>
In-Reply-To: <445407@nixpkgs.nixlore.dev>
References: <445407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445407#issuecomment-3360594878
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you clarify what the `darwinDriver` passthru attr of kmonad represent, what is used for and where the relevant information for it comes from?

darwinDriver by name is something i have made up, but it's the same api between kanata and kmonad. the purpose is that wms that depend on karabiner-hiddevice-driverkit use specific versions of that driver per package, and updating to newer versions can be a massive workload to the project. So this output of darwinDriver would ideally be used in nix-darwin or home-manager as an output that specifies the exact package that works with that program.

for example 
```nix

let cfg = services.kmonad;
in

{
# bla blah other stuff

config = lib.mkIf cfg.enable {
  # other kmonad setup stuff
    services.karabiner-dk = lib.mkIf isDarwin {
            enable = true; 
            package = cfg.package.darwinDriver;
            };
            
      };
}
```
```nix
let cfg = services.karabiner-elements;

in {

# bla bla
 config = lib.mkIf cfg.enable {
        services.karabiner-dk = {
           enable = true;
           package = cfg.package.driver
         };

     };
}

```
then this will show an error that multiple versions of karabiner-dk are configured, it will make sure multiple devices aren't using that driver by providing an output from each derivation that uses karabiner-driverkit  to be piped into the driver service
