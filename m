From: "handy-sun" <handy-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: beszel
Date: Thu, 16 Apr 2026 13:14:12 +0000
Message-ID: <510220.c4260329931@nixpkgs.nixlore.dev>
In-Reply-To: <510220@nixpkgs.nixlore.dev>
References: <510220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510220#issuecomment-4260329931
X-GitHub-Login: handy-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I won't be able to use the Darwin system for a few days.
I'm not very familiar with Nix packaging. Should I add the `postPatch` attribute?

I am currently using overlays in Darwin to use older versions to avoid build failures.
```nix
{
  ...
}:
let
  beszelVersion = "0.18.4";
in
{
  nixpkgs.overlays = [
    (final: prev: {
      beszel = prev.beszel.overrideAttrs (
        finalAttrs: prevAttrs: {
          version = beszelVersion;
          src = prev.fetchFromGitHub {
            owner = "henrygd";
            repo = "beszel";
            tag = "v${finalAttrs.version}";
            hash = "sha256-Ugxy23bLrKIDclrYRFJc6Nq4Ak2S3OLeyMaxuRkS/tY=";
          };
          vendorHash = "sha256-V9P3VP4CsboaWPIt/MhtxYDsYH3pwKL4xK5YcLKgbI8=";

          tags = [ ];
          checkFlags = [ ];
        }
      );
    })
  ];
}
```
reference: [my nix config](https://github.com/handy-sun/expnix/blob/main/overlays/beszel.nix)
@arunoruto
