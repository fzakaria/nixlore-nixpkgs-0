From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: emacs.pkgs.org
Date: Wed, 02 Sep 2026 08:41:08 +0000
Message-ID: <558784.c5506876704@nixpkgs.nixlore.dev>
In-Reply-To: <558784@nixpkgs.nixlore.dev>
References: <558784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558784#issuecomment-5506876704
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Temporary workaround:

```nix
{
  emacs,
  emacsPackagesFor,
  
  # Needed to load the fetchelpa helper.
  pkgs,
}:

let 
  emacsWithOverrides = (emacsPackagesFor emacs).overrideScope (
    self: super: {
      org = super.org.overrideAttrs (
        orig:
        let
          fetchurl = pkgs.callPackage (
            pkgs.path + "/pkgs/applications/editors/emacs/elisp-packages/fetchelpa.nix"
          ) { };
          
          version = "9.8.10";
        in
        # Don't override after nixpkgs catches up:
        if pkgs.lib.strings.versionOlder orig.version version then
          {
            inherit version;
            src = fetchurl {
              url = "https://elpa.gnu.org/packages/org-${version}.tar";
              sha256 = "sha256-iQqd1cTx0nn27Qs9EGcNeWqsy3/ccaKmZc0VO+xGPx0=";
            };
          }
        else
          orig
      );
in
emacsWithOverrides
```

I could not figure out how to access the `fetchurl` function from `fetchelpa.nix` without loading the file.  If someone wants to point out how to do that I would be very appreciative.
