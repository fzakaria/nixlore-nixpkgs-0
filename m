From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog-7.0: init at 7.0.5
Date: Wed, 18 Mar 2026 22:13:32 +0000
Message-ID: <500165.c4085894800@nixpkgs.nixlore.dev>
In-Reply-To: <500165@nixpkgs.nixlore.dev>
References: <500165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500165#issuecomment-4085894800
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for adding Graylog 7.0!

Since all previously packaged versions will be removed for 26.05, I think this is a good opportunity to clean things up rather than pile on another versioned package. Concretely, I'd suggest:
Drop the versioned attribute entirely. So, instead of adding `graylog-7_0`, just expose pkgs.graylog pointing directly at 7.0. The original justification for versioned names was coexistence of supported releases; that no longer applies here, especially if there is just one version available.

This allows further clean-ups almost for free:
A) The NixOS module `graylog.package` default can be simplified by removing the `stateVersion` condition(s).
B) We can move the package definition to `pkgs/by-name`.
C) This fits much better with the fact that we deploy one NixOS test instead of per-version tests, which don't fully serve their actual purpose anyway.
