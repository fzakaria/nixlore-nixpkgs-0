From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makemkv: 1.18.4 -> 2.0.0
Date: Wed, 30 Sep 2026 06:00:46 +0000
Message-ID: <568348.c5905117024@nixpkgs.nixlore.dev>
In-Reply-To: <568348@nixpkgs.nixlore.dev>
References: <568348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568348#issuecomment-5905117024
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> MakeMKV also releases source code, I got it to build from there.

that's already what happens. `sourceRoot` points at the `makemkv-oss` tarball, so the GUI, `mmccextr`, `mmgplsrv` and all three libs are compiled from source here.

The only things pulled out of `makemkv-bin` are `makemkvcon` and the data blobs in `src/share`, and those can't be built. `makemkvcon` is the actual engine and there's no source release for it. The GUI is just a frontend that spawns it, looking for it next to its own binary via `/proc/self/[exe](https://github.com/proc/self/exe)`, so without it you get `CANT_LOCATE_MAKEMKVCON` at startup.
