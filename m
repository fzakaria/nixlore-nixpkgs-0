From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overriding beets requires a `packageOverrides` argument to `python3.override` for `pyrate-limiter`
Date: Thu, 26 Feb 2026 17:40:02 +0000
Message-ID: <493689.c3968155179@nixpkgs.nixlore.dev>
In-Reply-To: <493689@nixpkgs.nixlore.dev>
References: <493689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493689#issuecomment-3968155179
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I was illustrating what you'd need even *without* this new temporary override. It would look something like this, I think:
```
      beets = (let
                python = pkgs.python3.override {
                  self = pkgs.python3;
                  packageOverrides = self: super: {
                    pyrate-limiter = super.pyrate-limiter_2;
                  };
                };
              in
                python.pkgs.toPythonApplication (
                python.pkgs.beets.override {
                  pluginOverrides = {
                    web.enable = true;
                  };
               }
             ))
```
and after the other PR is merged, it'll go back to the prior version.
