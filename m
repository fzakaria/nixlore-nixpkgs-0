From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tellico: migrate to by-name, modernize derivation
Date: Sun, 08 Feb 2026 01:29:19 +0000
Message-ID: <487645.c3865898454@nixpkgs.nixlore.dev>
In-Reply-To: <487645@nixpkgs.nixlore.dev>
References: <487645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487645#issuecomment-3865898454
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Changes LGTM but Im not sure why there's a rebuild

Part of the reason is that `poppler-glib` is now used instead of `poppler-qt6`. I'm not sure why, or if it's a problem, but switching to `kdePackages.poppler` switches it back to `poppler-qt6`.

The other reason there is a rebuild is the `rev -> tag` change. (I'd have sworn that fetchFromGitHub didn't cause a rebuild for that. But looks like fetchFromGitLab does (and maybe I'm misremembering the GitHub one).)

@guylamar2006 mind confirming whether poppler-glib or poppler-qt6 should be used (or if it doesn't matter)?
