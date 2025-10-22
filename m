From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] agda: parameterize agda infrastructure by Agda executable name
Date: Wed, 22 Oct 2025 15:45:39 +0000
Message-ID: <452961.r3366376608@nixpkgs.nixlore.dev>
In-Reply-To: <452961@nixpkgs.nixlore.dev>
References: <452961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452961#pullrequestreview-3366376608
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a bunch of completely non-blocking comments; my overall comment is that this use of `meta.mainProgram` as the configuration point seems odd and wrong to me.

Isn't the actual contract that whatever replaces `agda` needs to fulfill what it does, even if it uses a different name? 

In other words, if `agda2hs` is used, the trivial derivation that makes it symlink to the `$out/bin/agda` name would _also_ work for your purposes, as I understand it.
