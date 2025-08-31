From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glitchtip: Make working directory configurable, and writable
Date: Sun, 31 Aug 2025 16:23:57 +0000
Message-ID: <437607.r3171710177@nixpkgs.nixlore.dev>
In-Reply-To: <437607@nixpkgs.nixlore.dev>
References: <437607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437607#pullrequestreview-3171710177
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, thanks for raising this issue and proposing a solution for it. However, I think a cleaner way to fix this is to bind mount the target directory into the working directory, so we don't have to copy the entire glitchtip directory into the state. We should also cover uploading sourcemaps in the NixOS VM test. I opened a new PR at #438957 to implement both of that (and to add a `stateDir` option).
