From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 12.1.0 -> 12.3.0
Date: Sun, 28 Dec 2025 15:39:57 +0000
Message-ID: <474643.c3694835287@nixpkgs.nixlore.dev>
In-Reply-To: <474643@nixpkgs.nixlore.dev>
References: <474643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474643#issuecomment-3694835287
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk3/4 and qtbase build, paths on x86_64-linux are:

- /nix/store/3dwz8g2aga3xny8g4xmri6nz22aydjd2-gtk+3-3.24.51
- /nix/store/4z13lcbx2mz1mlxbgbl0jshc213imv7p-gtk4-4.20.3
- /nix/store/00vmsj35aanhbsypm5sipy15cvd031ph-qtbase-6.10.1

gimp couldn't be build because one of the dependencies, gjs, has a check failure, I will look into it later. It appears unrelated to harfbuzz though (excerpt from build log):


```
        > (gjs-console:2791): Gjs-CRITICAL **: 15:38:18.376: Attempting to run a JS callback during garbage collection. This is most likely caus…
        > The offending callback was destroy(), a vfunc.
```
