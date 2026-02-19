From: "astral303" <astral303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: displaycal: Python-related failure when starting calibration.
Date: Thu, 19 Feb 2026 18:58:50 +0000
Message-ID: <448007.c3929282253@nixpkgs.nixlore.dev>
In-Reply-To: <448007@nixpkgs.nixlore.dev>
References: <448007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448007#issuecomment-3929282253
X-GitHub-Login: astral303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the code uses `XDG_DATA_HOME` and first entry in `:`-separated `XDG_DATA_DIRS` (if `root`). Default first data dir is `/usr/local/share`, but it normalizes the path, so if it's symlinked, you're seeing the resolved path. 

Here's the code that determines the `ArgyllCMS` path referencing `appdata` or `commonappdata[0]` if `root`: https://github.com/eoyilmaz/displaycal-py3/blob/e94fc975cea371360e7862aefd2e8933ce994de6/DisplayCAL/config.py#L680-L682

Code sets those variables here:
https://github.com/eoyilmaz/displaycal-py3/blob/e76328b4248cd54911db1fc9ffdf158a09120784/DisplayCAL/defaultpaths.py#L250-L251

And here's the code to determine these dirs:
https://github.com/eoyilmaz/displaycal-py3/blob/e76328b4248cd54911db1fc9ffdf158a09120784/DisplayCAL/defaultpaths.py#L154-L170

So try setting `XDG_DATA_DIRS` env variable to something writable.
