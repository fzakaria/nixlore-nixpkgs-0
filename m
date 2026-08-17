From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stats: fails to launch on aarch64-darwin
Date: Mon, 17 Aug 2026 13:22:51 +0000
Message-ID: <553424.c5316642841@nixpkgs.nixlore.dev>
In-Reply-To: <553424@nixpkgs.nixlore.dev>
References: <553424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553424#issuecomment-5316642841
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i dug into this and its a buffer overflow bug with the struct NVMe SMART data is read into. it's present upstream but since nixpkgs compiles with a different version of swift they just happen to place the stack canaries in different places / with a different amount of bytes after locals so it crashes in nixpkgs but happens to not crash on the official release. i'll submit an upstream PR.

we could use a patch in nixpkgs but i think it's generally preferred to fix stuff like this upstream. it's a pretty simple fix so it should be quick to be accepted i think.
