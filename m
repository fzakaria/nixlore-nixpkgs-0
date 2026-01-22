From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: make `nodejs_*` depend on `nodejs-slim_*`
Date: Thu, 22 Jan 2026 19:37:39 +0000
Message-ID: <481461.c3786330359@nixpkgs.nixlore.dev>
In-Reply-To: <481461@nixpkgs.nixlore.dev>
References: <481461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481461#issuecomment-3786330359
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea that @Ma27 mentioned would be like this:
- Always just build the full nodejs for `nodejs-slim`, including `npm`.
- Move the npm binary and everything that belongs to it to the `$npm` output. So `nodejs-slim.bin` only contains node, but not npm. But `nodejs-slim.npm` contains the latter.
- Make `nodejs` a symlinkjoin of `nodejs-slim` and `nodejs-slim.npm`.

Same result, but one fewer build. Depending on how much overlap in the build system (configure etc.) there is between the current nodejs-slim and npm builds, this could also save some more build resources.
