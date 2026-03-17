From: "storytyler" <storytyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Insecure allow requires versioned package name.
Date: Tue, 17 Mar 2026 17:45:51 +0000
Message-ID: <500776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500776
X-GitHub-Login: storytyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey All, I recognise this is a small issue but nonetheless:

In order to add the package to a host config 'permittedInsecurePackages' is required and building without it returns the following as suggested:

build fail error
...
       Known issues:
        - Project uses LLMs to parse untrusted content, making it vulnerable to prompt injection, while having full access to system by default.

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) for `nixos-rebuild` you can add ‘openclaw-2026.3.12’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "openclaw-2026.3.12"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘openclaw-2026.3.12’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "openclaw-2026.3.12"
              ];
            }

No biggie, configuring as per the suggestion does build the package. My concern is that 'openclaw'/'openclaw-latest' cause build fails when used as the permitted package - leading me to believe that there is not currently a method for automating the update as the package name would have to be changed each time. 

Apologies if I'm missing something, it's an unstable package so perhaps this is something that will resolve itself once available in stable, and I may just not be using the proper package name to allow the permission with the updates. Or it may even be more secure this way so nobody gets an unexpected update to a tool that has had some security concerns. I have no idea! I was just considering diving into the weeds on this one when I saw somebody had uploaded a package. Many thanks friends, you're doing great work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/500776
