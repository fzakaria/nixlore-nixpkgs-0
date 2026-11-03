From: "maximizeIT" <maximizeIT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: fix hash
Date: Tue, 03 Nov 2026 13:32:46 +0000
Message-ID: <582675.c6605177505@nixpkgs.nixlore.dev>
In-Reply-To: <582675@nixpkgs.nixlore.dev>
References: <582675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582675#issuecomment-6605177505
X-GitHub-Login: maximizeIT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this PR on aarch64-darwin (macOS 27.2, Determinate Nix 3.22.3 / 2.35.2): it still fails, and the hash I get on darwin is stable across two fresh builds:
```
specified: sha256-prx9dX7kUvs/E3zopkaPk5LXh3xJAy5sZeum/W8L7cA=
   got:    sha256-dIveiaiPFGSItwLyeMuPDxTE9gpvvnlTCB/+nG24qCc=
```
So `node_modules` seems to differ between Linux (`prx9…`, as reported in #582673) and darwin (`dIve…`). A per-platform `outputHash` might be needed.
