From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nltk: 3.9.2 -> 3.9.4
Date: Thu, 25 Jun 2026 22:08:04 +0000
Message-ID: <534599.c4804576731@nixpkgs.nixlore.dev>
In-Reply-To: <534599@nixpkgs.nixlore.dev>
References: <534599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534599#issuecomment-4804576731
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds I suspect 3.9.3 is to blame. NLTK 3.9.2 started blocking reads outside of the scope of a given path, which is troublesome with nix, as all derivations live in their own scopes :) I haven't been able to find an env var that disables these checks yet (enabling this during test time really should be permitted...)
[3.9.3](https://github.com/nltk/nltk/blob/develop/ChangeLog) increased this:

> * Fix CVE-2025-14009: secure ZIP extraction in nltk.downloader
> * Block path traversal/arbitrary reads in nltk.data for protocol-less refs
> * Block path traversal/abs paths in corpus readers and FS pointers
