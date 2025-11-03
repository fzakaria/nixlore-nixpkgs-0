From: "dotdoom" <dotdoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: Add option createCommand
Date: Mon, 03 Nov 2025 21:02:52 +0000
Message-ID: <456803.c3482588938@nixpkgs.nixlore.dev>
In-Reply-To: <456803@nixpkgs.nixlore.dev>
References: <456803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456803#issuecomment-3482588938
X-GitHub-Login: dotdoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is reasonable.  Would you suggest to keep verification for `exclude` and `patterns` flags?  Those will error out if supplied to `import-tar`.

We can either skip them when corresponding options are empty lists, or do a string match a-la `let import-tar = config.command == "import-tar"; in { ... }`.

The cost of this flexibility is why I initially avoided it.
