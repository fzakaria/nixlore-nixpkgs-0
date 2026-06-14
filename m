From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/forgejo-runner: init
Date: Sun, 14 Jun 2026 17:19:13 +0000
Message-ID: <529621.c4702481921@nixpkgs.nixlore.dev>
In-Reply-To: <529621@nixpkgs.nixlore.dev>
References: <529621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529621#issuecomment-4702481921
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to also drop the nested `let in` scopes in `secretsType` and `tokenInstructionsCommon` (`token` and `tokenFile`).

`mkRemovedOptionModule [ "token" ]` and `mkRemovedOptionModule [ "tokenFile" ]` are less deduplicated now, but should be much easier to follow at the expense of.. *checks notes*..  7 additional lines of code.
