From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: fix pname misuse in urls
Date: Sun, 01 Feb 2026 10:31:26 +0000
Message-ID: <483962.c3830832553@nixpkgs.nixlore.dev>
In-Reply-To: <483962@nixpkgs.nixlore.dev>
References: <483962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483962#issuecomment-3830832553
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this shouldn't create any rebuilds

If the URL was rewritten to a different one, it wouldn't create a rebuild because it's a FOD and the hash hasn't changed. We should somehow verify that the URLs haven't changed.

My first concern is how does the script handle cases with multiple `pname`s? For example given this theoretical package:

```nix
{
  stdenv,
  fetchurl,
}:

let
  some-component = stdenv.mkDerivation rec {
    pname = "sub-package";
    version = "1.0.0";

    src = fetchurl {
      url = "https://some-software.com/${pname}/${version}";
      hash = "";
    };
  };
in
stdenv.mkDerivation rec {
  pname = "main-package";
  version = "1.0.0";

  src = fetchurl {
    url = "https://some-software.com/${pname}/${version}";
    hash = "";
  };

  buildInputs = [ some-component ];
}
```

I'll try to write a script that evaluates the `src.url` for packages, but I'm not sure how to solve the above problem yet.

(Sorry for "my" last comment, this is the first time I've tried https://github.com/DieracDelta/srcbot in the hope of automatically verifying that sources hasn't changed, but looks like it was designed to get the changed packages from CI/ user input.)
