From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow disabling compatibility symlinks for ImageMagick7
Date: Sat, 22 Nov 2025 23:07:23 +0000
Message-ID: <464055.c3567127385@nixpkgs.nixlore.dev>
In-Reply-To: <464055@nixpkgs.nixlore.dev>
References: <464055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464055#issuecomment-3567127385
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is something worth adding to the nixpkgs namespace, given that users can write a trivial wrapper like this:

```nix
runCommandLocal "${imagemagick.name}-only-exe" { } "mkdir -p $out/bin; ln -s ${lib.getExe imagemagick} $out/bin"
```
