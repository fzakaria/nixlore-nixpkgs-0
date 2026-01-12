From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] better-adb-sync: init at 1.4.0
Date: Mon, 12 Jan 2026 01:39:39 +0000
Message-ID: <478934.c3736619445@nixpkgs.nixlore.dev>
In-Reply-To: <478934@nixpkgs.nixlore.dev>
References: <478934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478934#issuecomment-3736619445
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After opening this PR, I discovered that PR https://github.com/NixOS/nixpkgs/pull/458377 also packages `better-adb-sync`.

I believe this version should be preferred for a few key reasons:

1.  Handles Runtime Dependency: This package is a wrapper around the `adb` command-line tool. My implementation uses `makeWrapperArgs` to add `android-tools` to the executable's `PATH`. Without this, the application fails at runtime.
2.  Source Fetching: This PR uses `fetchPypi`, which is the standard for packages available on PyPI. https://nixos.org/manual/nixpkgs/stable/#building-packages-and-applications
3.  Correct Metadata: The `mainProgram` attribute is set to `adbsync`, which matches the actual executable name.

I think this PR provides a more complete and correct solution.

I've commented on the other PR to link our efforts and, given their work, I've invited @lucc to be a co-maintainer.
