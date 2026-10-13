From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains.updater: cleanup 'ruff' diagnostics
Date: Tue, 13 Oct 2026 10:51:36 +0000
Message-ID: <573005.c6143919832@nixpkgs.nixlore.dev>
In-Reply-To: <573005@nixpkgs.nixlore.dev>
References: <573005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573005#issuecomment-6143919832
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a couple fixes found by [typechecking](https://github.com/astral-sh/ty):
- [`7aa5660` handle missing component in `kotlin_jps_plugin_info` & `requested_kotlinc_version`](https://github.com/NixOS/nixpkgs/pull/573005/changes/7aa5660b3d031b0c4e58a1305cb1f9a78484088f)
- [`ad32471` generalize `run_command` parameter types](https://github.com/NixOS/nixpkgs/pull/573005/changes/ad3247189e6178419d4d724b5656dc62a05dcca4)

I also noticed that `kotlin_jps_plugin_info` & `requested_kotlinc_version` are doing essentially the same thing; if `kotlin_jps_plugin_info` included the `version` in its return value then `requested_kotlinc_version` would not be needed. I'm not going to address that in this PR.
