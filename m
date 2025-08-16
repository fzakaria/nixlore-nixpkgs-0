From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] szurubooru: 2.5-unstable-2025-02-11 -> 2.5-unstable-2025-07-19, fix build for python3.13
Date: Sat, 16 Aug 2025 17:19:54 +0000
Message-ID: <427826.c3193798971@nixpkgs.nixlore.dev>
In-Reply-To: <427826@nixpkgs.nixlore.dev>
References: <427826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427826#issuecomment-3193798971
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > override the systemd service to use the patched version of it
> 
> That's what I think I'm doing by using `.package = pkgsSzuru.szurubooru.server` instead of `.package = pkgs.szurubooru.server`, by referring to the package imported by git rather than the global nixpkgs.
> 
> Is there anything additional I should be doing?

Yes: with this line, you only changed the version of the package `szurubooru`, but not the version of python used in the module `services.szurubooru`. To do so, here's a small patch you could add to your configuration:

```nix
let
  python = pkgs.python3;
  pyenv = python.buildEnv.override {
    extraLibs = [ (python.pkgs.toPythonModule cfg.server.package) ];
  };
in

{
  systemd.services.szurubooru = {
    environment = {
      PYTHONPATH =  lib.mkForce "${pyenv}/${pyenv.sitePackages}/";
    };
    
    path = lib.mkForce (
      with pkgs;
        [
          envsubst
          ffmpeg_4-full
        ]
       ++ (with python.pkgs; [
          alembic
          waitress
       ]));
  };
}
```
I didn't test it but I think it should work
