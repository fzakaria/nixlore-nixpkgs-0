From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: lvm2.man (run path)
Date: Mon, 25 Aug 2025 13:53:27 +0000
Message-ID: <434933.c3220378923@nixpkgs.nixlore.dev>
In-Reply-To: <434933@nixpkgs.nixlore.dev>
References: <434933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434933#issuecomment-3220378923
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since https://gitlab.com/lvmteam/lvm2/-/commit/c1bfc8737f08bf7558b2d788e9756f895cd9eaaa the upstream logic behind this is:

```
Autoactivation commands use a number of temp files in
.I #DEFAULT_RUN_DIR#
(with the expectation that
.I #DEFAULT_PID_DIR#
is cleared between boots).
```

previously it hard-coded `Autoactivation commands use a number of temp files in /run/lvm (with the expectation that /run is cleared between boots.)`. That is now sometimes the result, but sometimes we get `Autoactivation commands use a number of temp files in /run/lvm (with the expectation that /var/run is cleared between boots)` which really doesn't make sense. I'll [propose upstream](https://gitlab.com/lvmteam/lvm2/-/merge_requests/33) to make this `Autoactivation commands use a number of temp files in /run/lvm (with the expectation that it is cleared between boots)`.

Of course it'd still be good to make the sandbox less variable, that doesn't seem super easy - `extra-sandbox-paths /run` would expose too much, but I don't see a neat interface to make sure an empty directory shows up there.
