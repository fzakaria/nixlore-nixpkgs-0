From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pyspread: fix, adopt, modernize
Date: Wed, 31 Dec 2025 11:08:18 +0000
Message-ID: <466075.c3701993448@nixpkgs.nixlore.dev>
In-Reply-To: <466075@nixpkgs.nixlore.dev>
References: <466075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466075#issuecomment-3701993448
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow that is a truly a barrage of comments :)
This package seems to be in much better shape with your work, and it truly deserved some love. I must say this is a very qualitative self-review you did, more than i tested myself, so it is great you have found a bunch of stuff!

As far as i know, `.desktop` files go into `$out/share/applications/` which is fulfilled by the presence of 
```
$out
└── share
    └── applications
        └── pyspread.desktop
```

To avoid the duplicated tho, what do you think of having a symlink going from `$out/share/applications` -> `$out/lib/python3.13/site-packages/pyspread/share` (or maybe the other way around)?

I dont have deep knowledge on qt stuff, so i am not sure about the `qt.qpa.services` problem, hopefully someone in the discourse, discord or matrix may help you, or even the project upstream.

You may add the version bump directly if you feel like it is better to have it right away, but make sure to have a clean and organized commit history:
- `maintainers: add Merikei`
- `pyspread: add Merikei maintainer`
- `pyspread: fix, refactor`
- `pyspread: 2.4 -> 2.4.3` (optionally, in which case we will close r-ryantm's bump)

Lastly, it would be nice to have the AUTHORS file patched, i guess using `"${pyspread.dist}/AUTHORS"` instead of the current path within
```
with open(Path(__file__).parents[1] / "AUTHORS") as infile
```
(pyspread/main_window.py, line 723)
