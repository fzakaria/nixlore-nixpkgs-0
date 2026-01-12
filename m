From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlite: Enable tests
Date: Mon, 12 Jan 2026 16:09:31 +0000
Message-ID: <460060.c3739340671@nixpkgs.nixlore.dev>
In-Reply-To: <460060@nixpkgs.nixlore.dev>
References: <460060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460060#issuecomment-3739340671
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pulls Tcl into the Darwin bootstrap, which is a bit unfortunate. Thankfully Tcl itself doesn’t seem to pull in any additional dependencies, so maybe it’s okay. Unfortunately, I’m not sure we could get SQLite itself out of the bootstrap; we could potentially disable it in the bootstrap Python, but ATF → Kyua → SQLite seems like a hard dependency chain if we want to continue running the Apple libiconv tests. cc @NixOS/darwin-core

Edit: Oh, I see that’s precisely why we were pinged in the first place. I didn’t think to question why this ended up at the top of my inbox :) I am more concerned about adding another programming language to the bootstrap than I am about the rebuilds, but it seems like it doesn’t blow up the bootstrap chain or anything. Let’s see if Randy has any thoughts about whether we can cut SQLite out of the bootstrap, though.
