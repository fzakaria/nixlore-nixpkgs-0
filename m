From: "chrisheib" <chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build: gnutls-3.8.10 testsuite fails on zen5
Date: Sun, 07 Sep 2025 10:14:45 +0000
Message-ID: <440279.c3263648205@nixpkgs.nixlore.dev>
In-Reply-To: <440279@nixpkgs.nixlore.dev>
References: <440279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440279#issuecomment-3263648205
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okey, after playing around with it for a few days I think I'll give up, but it has been a fun adventure. 
My learnings: gnutls is not the problem, I think the build failures were just transient. 
There are a couple of packages that build fine, but some tests fail (like assimp). 

I setup a local nixpgks clone with `nix.nixPath = [ "nixpkgs=/home/stschiff/projects/nixpkgs" ]`. Whenever I encountered a check error I went into the package definition and added a `doCheck = false;` 

In some packages like rapidjson there are already decisions in place because the tests are known to be flaky. https://github.com/NixOS/nixpkgs/blob/8eb28adfa3dc4de28e792e3bf49fcf9007ca8ac9/pkgs/by-name/ra/rapidjson/package.nix#L72
I guess I'd need to add '&& arch != znver5' in there somehow if I were to PR these back, but for testing I just disabled checks for these.

Packages I needed to touch:
- python-modules/coverage
- python-modules/pyrate-limiter
- assimp
- haskell-modules/cryptonite
- rapidjson
- libreoffice

Unfortunately even after that the build didn't finish and crashed at some of the many webkit setups. 
I think building my whole system doesn't work, so if I try again one day I'll work from an empty config and add packages as I go. 
Maybe stacking build caches like cc or a local nix-cache might improve usability, but so far it's really not feasible for daily driving. Makes me gain a new appreciation for what hydra does to empower nixos.
