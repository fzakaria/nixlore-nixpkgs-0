From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildComposerProject2: all FODs broken
Date: Fri, 17 Oct 2025 13:45:20 +0000
Message-ID: <451395.c3415689612@nixpkgs.nixlore.dev>
In-Reply-To: <451395@nixpkgs.nixlore.dev>
References: <451395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451395#issuecomment-3415689612
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Immediate fix is in https://github.com/NixOS/nixpkgs/pull/452933.

But after thinking about this more I came to the conclusion that either we rip out `autoload.php` and `vendor/composer` from out-paths created by `buildComposerProject2` or the entire approach is a dead-end: because we can either backport all composer updates from now on (and all corresponding hash updates - to maintain the ability to automatically backport security releases) or keep the hashes stable on release branches (which would be important for out-of-tree usage).
