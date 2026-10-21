From: "fdeitylink" <fdeitylink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: forced unavoidable update when launching on aarch64-darwin
Date: Wed, 21 Oct 2026 21:30:15 +0000
Message-ID: <576234.c6326986804@nixpkgs.nixlore.dev>
In-Reply-To: <576234@nixpkgs.nixlore.dev>
References: <576234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576234#issuecomment-6326986804
X-GitHub-Login: fdeitylink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have looked into this myself; there's no clear fix that I see but some notes that may help

* The new update workflow provides no way to pin a version/release (as documented in https://github.com/NixOS/nixpkgs/pull/507728#issuecomment-4232946013), with a minor caveat:
    * The Rust-based native module receives an `UpdateToLatest` command which takes `skip_{host,module,all_module}_delta` parameters, but Discord's JS bundle only enables these flags when a host or module install fails. `SKIP_{HOST,MODULE}_UPDATE` are both ignored for this updater, although `ALLOW_OPTIONAL_UPDATES` is respected.
* #532084 provides a fix (forcing Discord to use the old updater) but this no longer works because the `USE_NEW_UPDATER` option is obsolete. I didn't see any other way of forcing the old updater on Darwin.
* Discord provides a `NEW_UPDATE_ENDPOINT` option which could be pointed to a local webserver which serves a static manifest. Maybe the binary can be wrapped to spawn a webserver alongside the actual application?
