From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overriding beets requires a `packageOverrides` argument to `python3.override` for `pyrate-limiter`
Date: Thu, 26 Feb 2026 10:55:37 +0000
Message-ID: <493689.c3965828438@nixpkgs.nixlore.dev>
In-Reply-To: <493689@nixpkgs.nixlore.dev>
References: <493689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493689#issuecomment-3965828438
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was the issue for me. Makes it even more fiddly to add plugins, e.g. to enable a plugin users already need to write:
```
       beets = (python3.pkgs.toPythonApplication (
                python3.pkgs.beets.override {
                  pluginOverrides = {
                    web.enable = true;
                  };
               }
             ))
```
and that's why it was breaking for me. But I guess the additional need for `packageOverrides` will only be temporary.
