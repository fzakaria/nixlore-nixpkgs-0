From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-options-doc: builtins.toFile creates options.json without proper store path context
Date: Tue, 03 Feb 2026 14:29:37 +0000
Message-ID: <485682.c3841672019@nixpkgs.nixlore.dev>
In-Reply-To: <485682@nixpkgs.nixlore.dev>
References: <485682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485682#issuecomment-3841672019
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so, bad news. I don't think I fixed it anymore I think I was getting some weird cache action when I tested it that made me think it was fixed.

Good news. I also did not break it and likely made it faster.

It warns about using builtins.derivation for the same purpose now.

FWIW I have [this which doesn't warn](https://github.com/BirdeeHub/nix-wrapper-modules/blob/899b9c8f5331d9cfe649750e11a9b6971747493c/ci/docs/default.nix#L46-L63) but for a different project.

But I also think most of what I am doing in that particular section I linked is possibly overcomplicated and only necessary because I was already using __structuredAttrs

I think this because the following also doesn't warn or anything when you build it

```nix
pkgs.stdenv.mkDerivation {
  passAsFile = [ "test" ];
  test = builtins.unsafeDiscardStringContext "${pkgs.hello} --greeting ${pkgs.coreutils}";
  buildPhase = "cat \"$testPath\" > $out";
  name = "testdrv";
  src = "";
  dontUnpack = true;
}
```

Likewise neither does this

```nix
pkgs.runCommand "test" {
  passAsFile = [ "test" ];
  test = builtins.unsafeDiscardStringContext "${pkgs.hello} --greeting ${pkgs.coreutils}";
}
"cat \"$testPath\" > $out"
```

And from testing, doing the above also does not provision it to your system.

So at the very least, what I did was sound but maybe not sufficient.
