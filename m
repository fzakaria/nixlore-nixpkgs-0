From: "eldios" <eldios@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ratspeak: init at 1.0.25
Date: Tue, 04 Aug 2026 02:05:15 +0000
Message-ID: <547494.c5173765028@nixpkgs.nixlore.dev>
In-Reply-To: <547494@nixpkgs.nixlore.dev>
References: <547494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547494#issuecomment-5173765028
X-GitHub-Login: eldios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to update to 1.0.26c... but nothing works, I gave up.

Both v1.0.26 and v1.0.26c are marked as pre-releases on GitHub; the latest stable release is still v1.0.25, so I would keep the package as is for now (the bundled update.sh follows releases/latest on purpose, which skips pre-releases).

About the failure you hit: bumping the app tag alone leaves the protocol crates behind, and v1.0.26c needs sibling APIs added after the v1.0.25 pins (IdentityGatePolicy, delivery_ratchet, etc.). I ran the update path against v1.0.26c with the siblings date-matched to the tag date and it builds fine for me after that.

So the next stable release should in theory just be a mechanical bump. 

Also, not sure if you saw it already but defidude is moving on ratspeak/Ratspeak#40 already: lrgp-rs now has per-release ratspeak-v1.0.2x tags and the author is actively working on the dependency setup this week, so these pins should become plain tags soon.
