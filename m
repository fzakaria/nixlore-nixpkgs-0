From: "byteflavour" <byteflavour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zitadel: 2.71.7 -> 4.20.3, zitadel-login: init at 4.20.3, protoc-gen-js: 3.21.4 -> 4.0.2
Date: Fri, 11 Sep 2026 12:11:29 +0000
Message-ID: <561044.c5634251471@nixpkgs.nixlore.dev>
In-Reply-To: <561044@nixpkgs.nixlore.dev>
References: <561044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561044#issuecomment-5634251471
X-GitHub-Login: byteflavour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Went with 1 for now. `zitadel` exposes `passthru.protoPackageGenerated`, and `zitadel-login` takes it from there and keeps only its own `pnpmDeps`; its `javascript.nix` is gone. Only the generated package turned out to be needed, so `protoImage` stays internal to `zitadel`. The description and the `zitadel-login` commit message now spell out what is shared and what is not. If you would rather have the single pnpm store from 2, that is a small change on top.
