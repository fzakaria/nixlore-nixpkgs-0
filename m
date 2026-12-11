From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-toolsai.jupyter: drop synthetic install timestamp
Date: Fri, 11 Dec 2026 07:06:37 +0000
Message-ID: <598415.c7612911324@nixpkgs.nixlore.dev>
In-Reply-To: <598415@nixpkgs.nixlore.dev>
References: <598415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598415#issuecomment-7612911324
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211070637.-5IZ_hORKVjHahP7NyOlWYCgk0FpDCJKdIJJtYTr0JE@z>

The build is still reproducible. The recipe uses the same hash-pinned VSIX and writes the same fixed identity metadata, with `installedTimestamp` omitted. I built the patched package twice on x86_64-linux and got identical Nix output hashes.

VS Code treats `0` as a present install timestamp. When the size is missing, it tries to backfill it by writing to the read-only `package.json`. With the timestamp omitted, Jupyter still activated in VS Code 1.148.0 and the manifest-write error disappeared.
