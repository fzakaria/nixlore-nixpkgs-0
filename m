From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karakeep: 0.27.0 -> 0.28.0
Date: Wed, 10 Dec 2025 09:54:32 +0000
Message-ID: <460194.c3636255215@nixpkgs.nixlore.dev>
In-Reply-To: <460194@nixpkgs.nixlore.dev>
References: <460194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460194#issuecomment-3636255215
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

srcDir seems fine, since calling function uses workRoot which is a temp dir: https://github.com/karakeep-app/karakeep/blob/4f025f5aafe632828322bfc250235cf63e7983a0/apps/cli/src/commands/dump.ts#L134C11-L134C19, so I'm guessing you mean outFile? 

outFile can be set as a flag by the CLI, but would you like to see the default be set to CWD or something like that?     `const outFile = opts.output ?? path.resolve(`karakeep-dump-${ts}.tar.gz`);`
