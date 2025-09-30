From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.3.0 -> 2025.6.0
Date: Tue, 30 Sep 2025 13:12:38 +0000
Message-ID: <434721.c3352079246@nixpkgs.nixlore.dev>
In-Reply-To: <434721@nixpkgs.nixlore.dev>
References: <434721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434721#issuecomment-3352079246
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I was actually thinking of `footest.driver`'s `./result/bin/nixos-test-driver -I` and not `footest.driverInteractive` -- driverInteractive seems to use a different qemu?
But that aside, the system inside the VM seems identical (same kernel/initrd/init= argument); so I stand by my argument that the main difference is probably going to be timing for when you run the `test_script()` inside the vm

As a matter of fact, I didn't see the 404 on `/common/onlyoffice/dist/v8/document_editor_service_worker.js` while running the test from script, but I got it when running interactively (that didn't fail the test though), so there must be something with that but I'm not quite sure what :/

With that said, an hour later the potato I run cryptpad on finished upgrading to this PR's state; I get similar 404 errors but things seem to work overall.
I can't recall if multi-user editing was that cumbersome (at least in spreadsheets, it doesn't seem to share edits in realtime, there's a box saying the cell was modified by another user but I need to hit ctrl+S to sync manually?!)
I tried adding a symlink for the document_editor_service_worker.js and that gets through the 404 but it now fails with a CSP worker-src: none error, so it's obviously not something cryptpad wants to load, and I guess it's working as intended...

I've loaded the /checkup page as well and there seems to be no problem.

I'm happy with how far we got, I think this can get in as is and if someone reports some actual behavioral problem we can always dig deeper.
