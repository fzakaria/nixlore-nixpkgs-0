From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchPnpmDeps: exclude links/ from checkedAt cleanup
Date: Mon, 22 Jun 2026 17:41:03 +0000
Message-ID: <501300.c4771142770@nixpkgs.nixlore.dev>
In-Reply-To: <501300@nixpkgs.nixlore.dev>
References: <501300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501300#issuecomment-4771142770
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered the same `jq: parse error: Invalid numeric literal` while packaging [XMCL](https://github.com/Voxelum/x-minecraft-launcher).
The difference in my case is that the problematic JSONC file is not in the project’s source code, but comes from a third-party dependency (`links/.../typedoc/tsconfig.json`). Therefore, it cannot be fixed from within the package itself without patching the pnpm repository in `preFixup`, and for an issue that essentially falls under `fetchPnpmDeps`, this approach does not seem appropriate.

So, should we merge this PR to improve this behavior, or do I still need to manually write the `preFixup`?
