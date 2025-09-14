From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/*: fix docs to use "returns" instead of "return"
Date: Sun, 14 Sep 2025 12:29:00 +0000
Message-ID: <442388.c3289503006@nixpkgs.nixlore.dev>
In-Reply-To: <442388@nixpkgs.nixlore.dev>
References: <442388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442388#issuecomment-3289503006
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Python [`tempfile`](https://docs.python.org/3/library/tempfile.html#tempfile.mkdtemp) seems to be a mix. So is Haskell [`Data.List`](https://hackage.haskell.org/package/base-4.21.0.0/docs/Data-List.html).
> Java [`ArrayList`](https://docs.oracle.com/javase/8/docs/api/java/util/ArrayList.html) uses present tense.

I think if its a mixture in Python/Haskell, this may reflect historical inconsistencies or differences in style enforcement if they did even want to follow diataxis.

> Where did you read that? I couldn't find it. I'd like to stick to their advice, so I'm genuinely interested.

Diataxis itself doesn't state that directly. But i think its valid to derive that from a language perspective that imperative isn't descriptive, it reads like a command. (see pep-257 below which uses that as a statement as well), i found some example of projects, which use some form of `active voice, present` in their guides:

- [rust rfc 0505](https://rust-lang.github.io/rfcs/0505-api-comment-conventions.html#formatting)
- [vaadin documentation guides](https://vaadin.com/docs/latest/contributing/docs/styleguide#present-tense)

- [google android docs styleguid](https://android.googlesource.com/platform/external/google-styleguide/%2B/refs/tags/android-s-beta-2/pyguide.md#3_8_3-functions-and-methods)
- [sweetpea api docs stylguide](https://sweetpea-org.github.io/guide/contributing/rest_style_guide.html#functions)

In contrast to that pep-257 uses imperative language:

- [pep-257](https://peps.python.org/pep-0257/) (2001)

Which they say by themselves they don't want it to be a description - (connection to the point made earlier)

> The docstring is a phrase ending in a period. It prescribes the function or method’s effect as a command (“Do this”, “Return that”), not as a description; e.g. don’t write “Returns the pathname …”.

I'd like to recommend *imperative* for user required actions/interactions, while using present tense to describe *things* (such as functions). That could benefit our documentation clarity and aligns with many other projects and recommendations out there.
