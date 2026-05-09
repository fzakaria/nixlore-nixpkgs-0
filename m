From: "TheColorman" <TheColorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsi686Linux.openldap: test checks won't let it compile on x86_64
Date: Sat, 09 May 2026 16:41:18 +0000
Message-ID: <514113.c4413020632@nixpkgs.nixlore.dev>
In-Reply-To: <514113@nixpkgs.nixlore.dev>
References: <514113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514113#issuecomment-4413020632
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have bisected OpenLDAP down to this specific commit: https://git.openldap.org/openldap/openldap/-/commit/8a5915b09e16b5e339b37c204defccb83f7cc21a

Test 17 passes just fine for me when compiling for i686 up until this commit, where the test starts failing. The test has been described as flaky, but I haven't had any flakiness. For me, it succeeds consistently before this commit and it fails consistently on this commit and after.

EDIT: this implies that OpenLDAP has a bug when compiled for i686 that hasn't been caught upstream yet.
