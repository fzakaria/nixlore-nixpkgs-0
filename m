From: "willieseabrook" <willieseabrook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gscan2pdf
Date: Wed, 31 Dec 2025 03:14:22 +0000
Message-ID: <472749.c3701331211@nixpkgs.nixlore.dev>
In-Reply-To: <472749@nixpkgs.nixlore.dev>
References: <472749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472749#issuecomment-3701331211
X-GitHub-Login: willieseabrook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same issue after upgrading my flake based setup from 24.11 to 25.11.

@zax71 my workaround is that I because I pull both pkgs and pkgs-unstable into my flake I can do the following and it builds:

```
  environment.systemPackages = with pkgs; [
    # Most packages etc
    
  ] ++ (with pkgs-unstable; [
    # Scanning
    # TODO: can't build this from packages after nixos 25.11 upgrade
    gscan2pdf
  ]);
```
