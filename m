From: "BartWaardenburg" <BartWaardenburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallow: init at 2.101.0
Date: Sun, 21 Jun 2026 14:11:37 +0000
Message-ID: <517241.c4762238190@nixpkgs.nixlore.dev>
In-Reply-To: <517241@nixpkgs.nixlore.dev>
References: <517241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517241#issuecomment-4762238190
X-GitHub-Login: BartWaardenburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good call, thanks for pushing on this. The package now builds and installs all three binaries directly: `fallow`, `fallow-lsp`, and `fallow-mcp`. No npm in the loop, they land on `PATH`, so MCP clients can use `"command": "fallow-mcp"` and editors can point straight at `fallow-lsp`. The build is scoped to those three so the internal helper bins stay out, and I verified locally with `nix-build` that all three run.
