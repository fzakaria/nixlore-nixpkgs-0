From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zitadel: 2.71.7 -> 4.20.3, zitadel-login: init at 4.20.3, protoc-gen-js: 3.21.4 -> 4.0.2
Date: Tue, 03 Nov 2026 09:24:20 +0000
Message-ID: <561044.c6599923133@nixpkgs.nixlore.dev>
In-Reply-To: <561044@nixpkgs.nixlore.dev>
References: <561044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561044#issuecomment-6599923133
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've used a version based on top of this for 2 weeks now, seems to work fine.

My clanker found this problem with the license though, haven't verified it though:

One issue: console.nix sets license = lib.licenses.asl20. According to upstream's [LICENSING.md](https://github.com/zitadel/zitadel/blob/main/LICENSING.md), only proto/ and apps/docs/ are Apache-2.0, and apps/login/, packages/zitadel-client/ and packages/zitadel-proto/ are MIT. console/ therefore falls under the repository-wide AGPL-3.0-only, so this should be lib.licenses.agpl3Only.
