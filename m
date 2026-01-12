From: "TheRobot2105" <TheRobot2105@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad-unstable: fix version number
Date: Mon, 12 Jan 2026 08:06:25 +0000
Message-ID: <478887.c3737317454@nixpkgs.nixlore.dev>
In-Reply-To: <478887@nixpkgs.nixlore.dev>
References: <478887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478887#issuecomment-3737317454
X-GitHub-Login: TheRobot2105
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would leave version as is `2021.01-unstable-2025-10-27` to satisfy the nixpkgs convention.

This selects only the second part of the Version and then replaces the `-` with `.` and doesn't use `substring 17`
```nix
"-DOPENSCAD_VERSION=\"${builtins.replaceStrings ["-"] ["."] (lib.strings.getVersion version)}\""
```
