From: "TheRobot2105" <TheRobot2105@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad-unstable: fix version number
Date: Sun, 11 Jan 2026 21:01:18 +0000
Message-ID: <478887.c3735818494@nixpkgs.nixlore.dev>
In-Reply-To: <478887@nixpkgs.nixlore.dev>
References: <478887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478887#issuecomment-3735818494
X-GitHub-Login: TheRobot2105
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just looked at the convention and you are right.

an alternative approach would be modifying the cmake flag for the version something like this.
```cmake
"-DOPENSCAD_VERSION=\"${builtins.substring 17 (-1) (builtins.replaceStrings [ "-" ] [ "." ] version)}\""
```

maybe this would be better
