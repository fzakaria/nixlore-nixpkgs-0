From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: 2.54.0 -> 2.55.0
Date: Fri, 10 Jul 2026 20:48:09 +0000
Message-ID: <537119.c4939419503@nixpkgs.nixlore.dev>
In-Reply-To: <537119@nixpkgs.nixlore.dev>
References: <537119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537119#issuecomment-4939419503
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...got it. Having separate debug info means the build environment has the variable `debug` set to the path of the debug output. The Git tests are written in bash, they don't particularly try to clean their environment before they run, and bash can't distinguish between "`$debug` is set because that's how the script records that the `--debug` argument was passed on the command line" and "`$debug` is set because it's inherited from the environment".
