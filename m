From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: use evalModule to typecheck plugins config
Date: Mon, 09 Mar 2026 16:50:18 +0000
Message-ID: <488793.c4025201135@nixpkgs.nixlore.dev>
In-Reply-To: <488793@nixpkgs.nixlore.dev>
References: <488793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488793#issuecomment-4025201135
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> question: Will this break things, i.e. does it need a release notes entry?

Names and types dont change so in general it shouldn't. It can trigger issues if users passed extra fields different from config/optional/plugin. For instance home-manager passes a "runtime" argument to allow creating additionnal files that will need to be stripped down before passing the list to `makeVimPackageInfo`.

> This will probably require an update to the neovim section in the nixpkgs user manual

These arguments were already documented I think so we shall be fine.
