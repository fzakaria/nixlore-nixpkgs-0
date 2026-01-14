From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio-linux-shell: init at 1.0.0-beta.13
Date: Wed, 14 Jan 2026 19:14:08 +0000
Message-ID: <468728.c3751178859@nixpkgs.nixlore.dev>
In-Reply-To: <468728@nixpkgs.nixlore.dev>
References: <468728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468728#issuecomment-3751178859
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks. I had to add `libxkbcommon` to `--prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL libxkbcommon ]}` to make it work (otherwise I got a failure because a so could not be loaded)

I can't reproduce this locally, unfortunately, but I've now patched the paths to `libxkbcommon.so.0` and `libxkbcommon-x11.so.0` in https://github.com/NixOS/nixpkgs/commit/e7fb8c7d8e7516a51f135e10cbe655c22fb707dd. Could you check if that works, too?

> I have tested the following version ([stremio-linux-shell: init at 1.0.0-beta.13]. However, launching this newer version of stremio still causes my PC to crash. I am then forced to reboot my PC to get back into NixOS unstable.

I tried to fix the libxkbcommon error you were seeing (see above), but I'm afraid I'm going to need a bit more information to investigate the "crash/hang" you're reporting. What makes you think it's related to the packaging of stremio, specifically?
