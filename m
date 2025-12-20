From: "497a" <497a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl: Not using /etc/
Date: Sat, 20 Dec 2025 08:16:24 +0000
Message-ID: <472492.c3677569989@nixpkgs.nixlore.dev>
In-Reply-To: <472492@nixpkgs.nixlore.dev>
References: <472492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472492#issuecomment-3677569989
X-GitHub-Login: 497a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't tried this yet, but it might be easier to do something like
> 
> system.replaceDependencies.replacements = [ {oldDependency = pkgs.openssl; newDependency = pkgs.openssl.override { conf = ./your.conf; } } ];
> 
> https://search.nixos.org/options?channel=unstable&query=replaceDependencies

While this of course works, it is not quite a solution but rather a work around if the goal is to modify the global openssl config. Furthermore I don't think it is reasonable having to do that for every relevant package when there should be a much more straight forward option.

Another plus of being able to use the config at /etc/ssl would be the possibility of introducing a nixos option for configuring openssl, the file format seems to be INI.
