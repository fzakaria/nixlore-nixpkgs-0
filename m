From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: add withJava option
Date: Thu, 18 Sep 2025 17:39:17 +0000
Message-ID: <443258.r3241196716@nixpkgs.nixlore.dev>
In-Reply-To: <443258@nixpkgs.nixlore.dev>
References: <443258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443258#pullrequestreview-3241196716
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff looks good. Running `nixpkgs-review` will take a while though, since it did trigger rebuilds due to reordering the `*buildInputs`, for ~5 versions of libreoffice. I will also build and test `libreoffice-fresh.override { withJava = false; }`.

> Regarding the passthrough: should jdk be null or just not part of the attrset at all?

I think null is fine. This may warrant a note in the changelogs perhaps, since `passthru.jdk` is now not guaranteed to exist for every libreoffice package, which downstream users may rely on. I can't find any [obvious out-of-tree uses](https://github.com/search?q=libreoffice.jdk+language%3Anix&type=code) for it though.
