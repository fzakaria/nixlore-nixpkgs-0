From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arftracksat: 1.0-unstable-2025-09-15 -> 1.0-unstable-2026-02-19
Date: Tue, 21 Jul 2026 00:20:51 +0000
Message-ID: <511240.c5028732793@nixpkgs.nixlore.dev>
In-Reply-To: <511240@nixpkgs.nixlore.dev>
References: <511240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511240#issuecomment-5028732793
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Data sources moved so had to test with:

```
  tle_tmp=$(mktemp)
  curl --fail --location \
    'https://celestrak.org/NORAD/elements/gp.php?GROUP=WEATHER&FORMAT=TLE' \
    --output "$tle_tmp" &&
  mv "$tle_tmp" /tmp/tle/weather.txt

  ./result/bin/arftracksat --no-download
```

Someone should report a bug upstream.
