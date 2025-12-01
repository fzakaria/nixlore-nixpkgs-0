From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockpit: add plugin system; cockpit-zfs: init at 1.2.12-2
Date: Mon, 01 Dec 2025 12:46:34 +0000
Message-ID: <465963.c3596381774@nixpkgs.nixlore.dev>
In-Reply-To: <465963@nixpkgs.nixlore.dev>
References: <465963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465963#issuecomment-3596381774
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some research and found what happened.
Cockpit cleans the environment for security concerns, so to add something to the environment, we need to rebuild it with --with-default-session-path or with the var COCKPIT_TEST_KEEP_PATH=1.
Using `--with-default-session-path` has two major drawbacks.
1. It forces the user to rebuild the cockpit when we add a new plugin
2. Some plugins need Python with libraries, which won't work in the way I did this because there will be multiple Python binaries in the PATH.

One latest concern I did not test is if we don't have any plugins, is it ok to have a PATH that begins with `:`
