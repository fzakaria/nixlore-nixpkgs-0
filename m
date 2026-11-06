From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli: 1.44.21 -> 1.46.1
Date: Fri, 06 Nov 2026 14:51:03 +0000
Message-ID: <576559.c6687680149@nixpkgs.nixlore.dev>
In-Reply-To: <576559@nixpkgs.nixlore.dev>
References: <576559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576559#issuecomment-6687680149
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ran this through nixpkgs-review and tested it properly, since it looks close to ready.

`nixpkgs-review` on x86_64-linux: awscli, git-remote-codecommit, pacu and iceshelf all build.

tested against a local rustfs server: mb/rb, cp up and down including a 40 MiB multipart upload with a checksum match, sync in both directions, mv, ls, rm, head-object, list-objects-v2, tagging, a presigned url with curl, and a wrong key getting rejected. also listed a real public bucket over https with no CA env vars set. all good.

the vendored cacert.pem matches the nixpkgs bundle byte for byte, so that part works too.

no problems found from my side. 1.46.2 is out too if you want to bump it here, but i wouldn't hold this up for that.
