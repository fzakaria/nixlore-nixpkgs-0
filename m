From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: drop, rustdesk-flutter: rename to rustdesk, libsciter: drop
Date: Wed, 28 Oct 2026 00:46:25 +0000
Message-ID: <579827.r5676379521@nixpkgs.nixlore.dev>
In-Reply-To: <579827@nixpkgs.nixlore.dev>
References: <579827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579827#pullrequestreview-5676379521
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As far as I know, when removing a package, you need to leave a throw in aliases.nix and explain the reason. Now pkgs.libsciter directly becomes "attribute missing". I suggest adding:
```nix
libsciter = throw "libsciter has been removed: it was the unfree, binary-only Sciter engine used by the deprecated Sciter build of rustdesk"; # Added 2026-10-27
```
