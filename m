From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authelia: 4.39.12 -> 4.39.16
Date: Fri, 03 Apr 2026 19:13:30 +0000
Message-ID: <452392.c4184828433@nixpkgs.nixlore.dev>
In-Reply-To: <452392@nixpkgs.nixlore.dev>
References: <452392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452392#issuecomment-4184828433
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest update seems to fix the hash mismatch we had previously but it still fails later in the `buildPhase` with a `getaddrinfo ENOTFOUND localhost`
-> https://github.com/nicomem/nixpkgs-review-gha/actions/runs/23957882914/job/69880537480#step:6:1025

Searching for this error, it may potentially be fixable by adding a `server: { host: '127.0.0.1' }` in the [vite.config.ts](https://github.com/authelia/authelia/blob/master/web/vite.config.ts): I'll try to test that
