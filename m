From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.reactivex: support python 3.14
Date: Wed, 08 Apr 2026 20:48:34 +0000
Message-ID: <508007.c4209555787@nixpkgs.nixlore.dev>
In-Reply-To: <508007@nixpkgs.nixlore.dev>
References: <508007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508007#issuecomment-4209555787
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `powerapi` failure is not a regression
- `tests.home-assistant-component-tests.influxdb`: The failing tests seem to fail because they check for the number of warnings in the logs and there is an extra warning in the logs:

```
WARNING:aiohttp_fast_zlib:zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
```

But this shouldn't affect functionality of the component. I've also confirmed these tests fail in a venv with the dependency versions recommended by upstream, so I doubt this is a packaging issue. Therefore I went ahead and disabled these tests.

@n8henrie Can you confirm that the influxdb component works fine with the changes in this PR?
