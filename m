From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: veloren
Date: Tue, 05 Aug 2025 10:34:52 +0000
Message-ID: <431034.c3154646956@nixpkgs.nixlore.dev>
In-Reply-To: <431034@nixpkgs.nixlore.dev>
References: <431034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431034#issuecomment-3154646956
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I can reproduce it with just:
```
nix build --expr 'with import ./nixos { configuration = { pkgs, ... }: { 
  environment.systemPackages = [ pkgs.veloren ];
}; }; vm'
```
I have absolutely no idea on what `buildEnv` is trying to do. It looks like a bug to me.

EDIT:

I figured the problem: I forgot a `-t` in the `install` command, so instead of creating directories and copyint the file inside it's creating two files called `pixmaps`, `metainfo`.
