From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deezer-enhanced, keybase-gui: mark as vulnerable due to EOL vendored Electron
Date: Tue, 10 Nov 2026 23:13:01 +0000
Message-ID: <584083.c6781889923@nixpkgs.nixlore.dev>
In-Reply-To: <584083@nixpkgs.nixlore.dev>
References: <584083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584083#issuecomment-6781889923
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, here's an overlay that allows testing the most recent `keybase` nightly (from 2026-09-17):

```nix
let
  version = "6.7.0";
  versionSuffix = "20260917142835.2f4402a6d5";
  rev = "2f4402a6d5195677a6cf6ae6f7161ca4deb41366";
in
  (_final: prev: {
    keybase =
      prev.lib.warnIf (prev.lib.versionAtLeast prev.keybase.version version)
        "nixpkgs now has keybase ${prev.keybase.version}; delete this overlay"
        (
          prev.keybase.overrideAttrs (old: {
            version = "${version}-unstable";
            src = old.src.override {
              inherit rev;
              tag = null;
              hash = "sha256-fWkOLkVtq8xIk70J5QKulInkIUxFi4mGYes0vCsZfqE=";
            };
            vendorHash = "sha256-C4VBjJvIrkKMfeyQ1bd0dPE4/WEBMKU1g8/EMEBfntE=";
            subPackages = [ "keybase" ];
          })
        );

    keybase-gui =
      prev.lib.warnIf (prev.lib.versionAtLeast prev.keybase-gui.version version)
        "nixpkgs now has keybase-gui ${prev.keybase-gui.version}; delete this overlay"
        (
          prev.keybase-gui.overrideAttrs (old: {
            version = "${version}-unstable";
            src = prev.fetchurl {
              url = "https://s3.amazonaws.com/tests.keybase.io/linux_binaries/deb/keybase_${version}-${versionSuffix}_amd64.deb";
              hash = "sha256-DhnWCLd3lFhV9ESMJjjjLS/auiyiORu4s5cGtR0CUI8=";
            };
            meta = old.meta // {
              knownVulnerabilities = [ ];
            };
          })
        );
  })
```
