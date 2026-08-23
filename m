From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pdfium: init at 7749; pdfium-binaries: alias to pdfium; pdfium-binaries-v8: drop
Date: Sun, 23 Aug 2026 17:02:12 +0000
Message-ID: <513864.c5387215563@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864#issuecomment-5387215563
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest version is trimmed and simplified:

- v8 and full are dropped completely;
- update script is rewritten to generate a json file with all hashes; then it's loaded into the package;
- added a simple integration test (that revealed a linkage issue on darwin that could not be caught by build, good!);
- added a special `cross` passthru test to confirm cross works;
- used a proper symlink farm to produce the right shape of the toolchain (like chromium does);
- all patches are now applied unconditionally;
- other minor style cleanups.

The package is still not obvious (gn plus cross considerations plus us not using their vendored libraries...) But I am not sure what else can be simplified or trimmed here; I'm all ears if anyone has more ideas.

@SuperSandro2000 whenever you find some time for this again.
