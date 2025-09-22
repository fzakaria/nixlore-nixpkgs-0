From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: relative flake path not working
Date: Mon, 22 Sep 2025 10:09:57 +0000
Message-ID: <433726.c3317997400@nixpkgs.nixlore.dev>
In-Reply-To: <433726@nixpkgs.nixlore.dev>
References: <433726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433726#issuecomment-3317997400
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I may be wrong but I believe that I was able to do `--flake foo#host` where `foo` was a flake in my registry. Now I've to do `--flake "flake:foo#host"`, I think that [af89730](https://github.com/NixOS/nixpkgs/commit/af8973050a97b09344bfdff27bfa1e91882b89be) introduced this.
> 
> I'm not opening a separate issue because honestly I'm not sure if this has to be changed or not, `--flake foo#host` should mean the flake `foo` in the registry and `--flake ./foo#host` the local relative path `./foo`?
> 
> What if the flake name in the registry is `./foo`? (I don't know if it's allowed)

I give up trying to normalize the paths here. It seems that people really (ab)use all weird behaviors from Nix. So from now on I think the sanest thing to do is to assume that the `foo` part from `foo#host` is a plain string, and let `nix` itself normalize it.
