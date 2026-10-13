From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfarranger: fix startup with inherited Python environments
Date: Tue, 13 Oct 2026 19:30:43 +0000
Message-ID: <573552.c6153512330@nixpkgs.nixlore.dev>
In-Reply-To: <573552@nixpkgs.nixlore.dev>
References: <573552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573552#issuecomment-6153512330
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To me that seems wrong. Unsetting a random env. variable in that case PYTHONPATH such that `pdfarranger` works seems wrong, also I see the motivation, you can say the derivation produced has sideeffects depending on `PYTHONPATH` which you want removed which is what Nix building should guarantee IMO and therefore the fix seems also ok. But PYTHONPATH maybe should be **unset** for all executables packaged with python cause it can just have weird side effects which breaks the "executable"...
