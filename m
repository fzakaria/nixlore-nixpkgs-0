From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.11] incus-lts: mark knownVulnerabilities
Date: Tue, 02 Jun 2026 16:46:29 +0000
Message-ID: <527134.c4604657467@nixpkgs.nixlore.dev>
In-Reply-To: <527134@nixpkgs.nixlore.dev>
References: <527134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527134#issuecomment-4604657467
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for taking care of this!

This now looks like quite an sensible and actionable Error:

```

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘incus-lts-6.0.6-unstable-2026-03-27’ in /home/tom/git/NixOS/nixpkgs/pkgs/by-name/in/incus/generic.nix:209 is marked as insecure, refusing to evaluate.


       Known issues:
        - CVE-2026-35527 (Moderate)
        - CVE-2026-40195 (Moderate)
        - CVE-2026-40197 (Moderate)
        - CVE-2026-40251 (Moderate)
        - CVE-2026-41647 (Moderate)
        - CVE-2026-41684 (Moderate)
        - CVE-2026-41685 (Moderate)
        - CVE-2026-40243 (Low)
        - CVE-2026-41648 (Low)
        - incus-lts v6 is no longer supported in nixpkgs given the unpatched security vulnerabilities.
       Please upgrade to NixOS 26.05 which includes incus-lts v7 or switch to the incus package.


       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) for `nixos-rebuild` you can add ‘incus-lts-6.0.6-unstable-2026-03-27’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "incus-lts-6.0.6-unstable-2026-03-27"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘incus-lts-6.0.6-unstable-2026-03-27’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "incus-lts-6.0.6-unstable-2026-03-27"
              ];
            }
```

Hoewer, as i noticed this break both the nixosTest.incus-lts as well as the nixosTest.incus. Not quite sure why that's the case yet. I don't think the packaging is the cause here. Might just be the test?
Otherwise this looks good and as long as this only breaks the test i'm in favour of merging this.
