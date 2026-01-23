From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balatro: add official icon
Date: Fri, 23 Jan 2026 18:46:03 +0000
Message-ID: <482912.c3791761891@nixpkgs.nixlore.dev>
In-Reply-To: <482912@nixpkgs.nixlore.dev>
References: <482912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482912#issuecomment-3791761891
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I kinda nerdsniped myself with that suggestion :rofl:

Here's a minimal fetcher that seems to work for google play icons. (No worries if this is more complexity than you'd like to introduce in this PR - the suggestion to have `withIcon ? false` seems good too.)

fetcher.nix
```nix
{
  lib,
  python3,
  runCommand,
}:
lib.makeOverridable (
  {
    appid,
    hash ? "",
  }:
  runCommand "${appid}.png" {

    nativeBuildInputs = [
      python3
    ];

    outputHashAlgo = null;
    outputHashMode = "flat";
    outputHash = if hash != "" then hash else lib.fakeHash;

    impureEnvVars = lib.fetchers.proxyImpureEnvVars;

    # assume play store icons are unfree
    meta.license = lib.licenses.unfree;
  } ''
    python3 ${./fetcher.py} '${appid}' "$out"
  ''
)
```

fetcher.py
```py
#!/usr/bin/env python3

import ssl
import sys
import urllib.request
from html.parser import HTMLParser

appid = sys.argv[1]
outpath = sys.argv[2]

# This seems like the only way to disable SSL with urlretrieve?
ssl._create_default_https_context = ssl._create_unverified_context

class IconScraper(HTMLParser):
    def handle_starttag(self, tag, attrs):
        if tag == "meta" and attrs[0] == ("property", "og:image"):
            assert attrs[1][0] == "content"
            icon_url = attrs[1][1]
            urllib.request.urlretrieve(icon_url, outpath)
            sys.exit(0)

url=f"https://play.google.com/store/apps/details?id={appid}"
contents = urllib.request.urlopen(url).read()
IconScraper().feed(str(contents))

# If we get this far, something went wrong :(
sys.exit(1)
```
