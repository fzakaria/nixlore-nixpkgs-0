From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Tue, 30 Dec 2025 17:23:56 +0000
Message-ID: <453557.r3618849396@nixpkgs.nixlore.dev>
In-Reply-To: <453557@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#pullrequestreview-3618849396
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PAM changes LGTM.

I don't _love_ having a specific package option for `pam_unix`, but this gives me some ideas for a more general mechanism to override module paths (for patching, or wholesale replacement like this) without having to update the individual rules. As long as this new option stays `internal`, I'm good with it.

For anyone curious about why `pam_unix_ng` exists, [this blog post](https://www.thkukuk.de/blog/no_new_privs/) by the `account-utils` author (sort of) explains. It's still not clear to me why it has to be a whole new implementation instead of a patch, though.
