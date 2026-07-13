From: "JudahGoldstein" <JudahGoldstein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deluge: No module named pkg_resources
Date: Mon, 13 Jul 2026 01:29:26 +0000
Message-ID: <540545.c4953644219@nixpkgs.nixlore.dev>
In-Reply-To: <540545@nixpkgs.nixlore.dev>
References: <540545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540545#issuecomment-4953644219
X-GitHub-Login: JudahGoldstein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as a temporary fix setting 
```
package = pkgs.deluge-2_x.override {
      python3Packages = pkgs.python3Packages.overrideScope (
        final: prev: {
          setuptools = prev.setuptools_80;
        }
      );
    };
```
will get you back up and running until an upstream fix.
