From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ghc: fix build on systems with older glibc
Date: Sat, 07 Feb 2026 12:29:27 +0000
Message-ID: <487673.c3864417413@nixpkgs.nixlore.dev>
In-Reply-To: <487673@nixpkgs.nixlore.dev>
References: <487673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487673#issuecomment-3864417413
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix impurely mounts /bin/sh from the host into the build environment. The entire closure of that version is used. But if that version was built with an older glibc than the thing being built in the sandbox, using LD_LIBRARY_PATH can cause the impure /bin/sh to break.
