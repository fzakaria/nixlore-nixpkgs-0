From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xonotic: add Darwin app bundle support
Date: Thu, 28 May 2026 18:28:07 +0000
Message-ID: <521771.c4567064216@nixpkgs.nixlore.dev>
In-Reply-To: <521771@nixpkgs.nixlore.dev>
References: <521771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521771#issuecomment-4567064216
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That warning happens with the current version of the package in nixpkgs. It happens because the package does not have a `meta.mainProgram` attribute set. This attribute is used to pick the correct binary from the package's `/bin/`directory when using for example `nix run nixpkgs#xonotic-sdl` because the binary name might not always equal the package name. It seems like this refactor did not add a `meta.mainProgram` attribute to the packages so I asked if the warning still happens with your changes. You should have seen this warning already if you add the package to your NixOS configuration and try to rebuild. Don't know if Nix-Darwin shows warnings like that on profile rebuild though, if you are a mac user maybe that's why you never saw this warning. If you don't see the warning normally, then please still add `meta.mainProgram` attribute to all the xonotic packages. I was going to make a PR for this but I saw that you are trying to refactor the package so don't want to cause any conflicts.
