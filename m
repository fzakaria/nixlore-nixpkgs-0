From: "Merikei" <Merikei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pyspread: fix, adopt, modernize
Date: Wed, 31 Dec 2025 02:24:59 +0000
Message-ID: <466075.c3701281798@nixpkgs.nixlore.dev>
In-Reply-To: <466075@nixpkgs.nixlore.dev>
References: <466075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466075#issuecomment-3701281798
X-GitHub-Login: Merikei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And final of this barrage of comments, I've found a bug where `<samp>Help</samp>` → `<samp>About pyspread...</samp>`
attempts to open the non-existant `$out/lib/python3.13/site-packages/pyspread/AUTHORS` file which is installed to `$out/lib/python3.13/site-packages/pyspread-2.4.3.dist-info/licenses/AUTHORS` instead.

As far as I can tell this is removed during packaging to PyPi since a hacky `install -Dm444 pyspread/AUTHORS $out/lib/python3.13/site-packages/pyspread/AUTHORS` fails (`install: cannot stat 'pyspread/AUTHORS': No such file or directory`) so again, **may be an upstream issue?**

That said, a hacky `install -Dm444 AUTHORS $out/lib/python3.13/site-packages/pyspread/AUTHORS` works, but hardcoding the python version seems like a bad idea.
