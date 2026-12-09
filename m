From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nsd: add protobufc to nativeBuildInputs
Date: Wed, 09 Dec 2026 21:15:48 +0000
Message-ID: <599482.c7566071308@nixpkgs.nixlore.dev>
In-Reply-To: <599482@nixpkgs.nixlore.dev>
References: <599482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599482#issuecomment-7566071308
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209211548.kyWguVhumZd0xeZYEw7w6GGDFlv0IoqOyVurHeCF24w@z>

> Please also set strictDeps, so we can catch these earlier.

Explanation: protobufc is used both at build time (`protoc-gen-c`) and runtime (`libprotobuf-c.so`), thus we need it in both `nativeBuildInputs` and `buildInputs`. For native compilation without strictDeps set, these two aren't really distinguished, hiding the problem.
