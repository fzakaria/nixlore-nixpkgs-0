From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: fix build on darwin
Date: Fri, 31 Oct 2025 14:04:57 +0000
Message-ID: <457144.c3473237258@nixpkgs.nixlore.dev>
In-Reply-To: <457144@nixpkgs.nixlore.dev>
References: <457144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457144#issuecomment-3473237258
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this same error on a couple of my out-of-tree packages. I managed to track it down to the `libc++` change in #398727: The Apple `libc++` implements `std::format` on top of `to_chars`, which only exists in the newer versions of macOS.

In this case, `mpd` itself is using `fmt` rather than the native `std::format`, so it _shouldn't_ be running into this… but that one `test` subdirectory is using `gtest`, which _is_ using `std::format`.
