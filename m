From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bats: use writeText instead of passAsFile
Date: Sat, 04 Apr 2026 16:27:44 +0000
Message-ID: <498267.c4187357641@nixpkgs.nixlore.dev>
In-Reply-To: <498267@nixpkgs.nixlore.dev>
References: <498267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498267#issuecomment-4187357641
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If __structuredAttrs is enabled $testScriptPath is empty, so we're calling `bats ""`

Ah. Right. I read "a file that does not exist" too literally. Confirmed I see the same with empty string and reported up at https://github.com/bats-core/bats-core/issues/1199.

> I'm a bit of two minds if inheriting the whole meta makes sense for something that is not the actual package but a symlinkJoin.

I wondered if you'd think so. I admit I'm not sure and don't have a strong opinion, but I was imagining a scenario like someone deciding to define a `batsFull` top-level attr that included all packaged libraries. IIRC it would show up weird (if at all?) in nixpkgs-search if the meta were missing.
