From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Passage: Add plugin passthru
Date: Sun, 20 Sep 2026 13:07:34 +0000
Message-ID: <524417.rc4057008598@nixpkgs.nixlore.dev>
In-Reply-To: <524417@nixpkgs.nixlore.dev>
References: <524417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524417#discussion_r4057008598
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix

I think it's pretty weird to maintain that list in `pass`. Counterproposals:

* each pass extension accepts `pass` as argument. When using `passage.withExtensions` we do `extension.override { pass = passage; }` and then we can express `meta.broken` as something like `lib.getName pass != "passage"`.
* Just move the list to `passage`'s packaging and make it an argument to `env`.
