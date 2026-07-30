From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak-builder-tools: init at 0-unstable-2026-06-09
Date: Thu, 30 Jul 2026 17:21:00 +0000
Message-ID: <544735.c5134072165@nixpkgs.nixlore.dev>
In-Reply-To: <544735@nixpkgs.nixlore.dev>
References: <544735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544735#issuecomment-5134072165
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have quickly tested if each of the binaries were able to run (would quickly fail if they didn't import, but `pip` does have some extra runtime imports). Would be nice to have a way to verify the binaries do run without failing, but none of these are versioned.

For python derivations, you can use [`pythonImportsCheck`](https://nixos.org/manual/nixpkgs/unstable/#using-pythonimportscheck) to check imports.

As you hinted, you can usually use [`versionCheckHook`](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook) to check the exe runs, but when unversioned you can write your own `installCheckPhase` that runs the exe (e.g. `--help` or some other lightweight command) and greps for expected output.
