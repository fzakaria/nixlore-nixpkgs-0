From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pocket-id: 1.6.4 -> 1.7.0
Date: Tue, 12 Aug 2025 12:37:10 +0000
Message-ID: <432938.r3110403512@nixpkgs.nixlore.dev>
In-Reply-To: <432938@nixpkgs.nixlore.dev>
References: <432938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432938#pullrequestreview-3110403512
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We haven't tested it yet, but changes look pretty good!

Since `pnpm` doesn't have a builder like `npm`, most of the time there are some extra things to do: remove non-deterministic `node_modules/.modules.yaml` file, remove dev dependencies with `pnpm prune --prod` for smaller closure size. However since we don't need to ship the `node_modules` directory as we get a nice `dist`, these can be skipped :)
