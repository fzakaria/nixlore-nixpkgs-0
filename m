From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: logseq
Date: Sat, 27 Jun 2026 14:29:52 +0000
Message-ID: <535206.c4818425933@nixpkgs.nixlore.dev>
In-Reply-To: <535206@nixpkgs.nixlore.dev>
References: <535206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535206#issuecomment-4818425933
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why the build freezes. Sorry about that.

You can always just pin to an older nixpkgs. Here's a flake-less version, which is easy to use. I just used the revision right before electron_39 got marked es EOL. The build is still cached so no need to rebuild.

Add this to your config:
```nix
{ pkgs, ... }:
let
  pkgs' = import (fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/ec0c722e017dfccbb2f66a8aafbe003320266d33.tar.gz";
    sha256 = "0jws2i94asr1yish76799gmyw51dj98n8badq3snc8prifmsd3a5";
  }) { system = pkgs.stdenv.hostPlatform.system; };
in
{
  /* config here */
}
```
and then you can do `pkgs'.logseq` in the relevant location in your config
