From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-desktop: 3.4.13 -> 3.5.7, package from source, add dtomvan as a maintainer
Date: Tue, 23 Sep 2025 23:37:12 +0000
Message-ID: <428742.c3325896866@nixpkgs.nixlore.dev>
In-Reply-To: <428742@nixpkgs.nixlore.dev>
References: <428742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428742#issuecomment-3325896866
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "open with" and custom URI scheme functionality seems very finnicky...

I think you need to specify `mimeTypes` in `makeDesktopItem` and add `%u` to `exec`. Also for that actually to work, the software needs to parse `process.argv` somewhere in the code, otherwise it will never work on Linux. On macOS, "open" is handled in some way other than command line arguments.
