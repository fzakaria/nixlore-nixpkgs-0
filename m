From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Java 25 Support Tracking Issue
Date: Thu, 02 Oct 2025 15:42:25 +0000
Message-ID: <430389.c3361924671@nixpkgs.nixlore.dev>
In-Reply-To: <430389@nixpkgs.nixlore.dev>
References: <430389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430389#issuecomment-3361924671
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@msgilligan Maybe you can advise, I'm not sure if this is a bug, user error, or something is still in flux.

The goal is to have jdk25 and `native-image` in my PATH.

Using nixpkgs master branch I've added 

```
environment.systemPackages = [
  pkgs.jdk25
  pkgs.graalvmPackages.graalvm-ce
]
```

but I'm getting this build error

```
┃        last 5 log lines:
┃        > pkgs.buildEnv error: two given paths contain a conflicting subpath:
┃        >   `/nix/store/djdgwyh06fzgsmg9rybin2kdrw6hkz2g-graalvm-ce-25.0.0/lib/src.zip' and
┃        >   `/nix/store/2bf1qp2js3489vm62sjaf4fl4ggcsz4a-openjdk-25+36/lib/src.zip'
┃        > hint: this may be caused by two different versions of the same package in buildEnv's `paths` parameter
┃        > hint: `pkgs.nix-diff` can be used to compare derivations
┃        For full logs, run:
```

Seems I can only have one or the other? 

Happy to report this as an issue, or go elsewhere if its user error.
