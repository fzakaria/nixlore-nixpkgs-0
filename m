From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: fix cross compilation
Date: Sat, 20 Dec 2025 11:12:49 +0000
Message-ID: <472619.c3677738227@nixpkgs.nixlore.dev>
In-Reply-To: <472619@nixpkgs.nixlore.dev>
References: <472619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472619#issuecomment-3677738227
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main motivation to use the same Node.js version is to reduce the build closure and make sure that pnpm scripts are run with the correct version. While `fetchPnpmDeps` shouldn't care too much (as it doesn't run any code), `pnpmConfigHook` might run install scripts using the wrong Node.js version (and potentially compile node-gyp modules against that) as well as any `pnpm run <script>` (or just `pnpm <script>`).
