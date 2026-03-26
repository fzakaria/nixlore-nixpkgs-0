From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre-web: fix build by relaxing wand dependency
Date: Thu, 26 Mar 2026 09:42:49 +0000
Message-ID: <503253.c4133125111@nixpkgs.nixlore.dev>
In-Reply-To: <503253@nixpkgs.nixlore.dev>
References: <503253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503253#issuecomment-4133125111
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got bitten by this issue but for me fixing wand only was not enough, ended up using 
```
pkgs.calibre-web.overridePythonAttrs {
      pythonRelaxDeps = [
        "wand"
        "regex"
        "flask-babel"
        "pypdf"
        "lxml"
      ];
    };
```
And that worked fine as those libs don't tend to break the api.
