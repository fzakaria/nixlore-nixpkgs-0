From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-{css,json}-languageserver: migrate to typescript 7
Date: Wed, 09 Sep 2026 16:19:43 +0000
Message-ID: <560523.c5605113571@nixpkgs.nixlore.dev>
In-Reply-To: <560523@nixpkgs.nixlore.dev>
References: <560523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560523#issuecomment-5605113571
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

> * Does it work? How was it tested?

I compared the build output with the originals using diffoscope, and the difference is trivial, so if it worked before it should work after this PR.

> * Which TypeScript version does upstream (vscode) use?

I think Microsoft still builds the extensions with TypeScript 6.

> * What about migrating `vscode-html-languageserver` as well?

I did not migrate `vscode-html-languageserver` as it depends on `${typescript_5}/lib/node_modules/typescript` at runtime, which doesn't exist in `typescript_7`, so the update would likely break it. Probably that's one of the reasons why a full TypeScript 7 migration hasn't been done upstream.
