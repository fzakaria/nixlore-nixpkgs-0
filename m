From: "kj" <kj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: support zfs-mount-generator
Date: Mon, 11 May 2026 17:03:24 +0000
Message-ID: <517731.c4422960314@nixpkgs.nixlore.dev>
In-Reply-To: <517731@nixpkgs.nixlore.dev>
References: <517731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517731#issuecomment-4422960314
X-GitHub-Login: kj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @adamcstephens, would this do? It's my first time writing a NixOS test. It only tests non-root pools as I wasn't sure if it was even possible to test on a ZFS root.

I also spent many hours trying to get it to work in another test with reboot. In my regular VM (installed via the ISO) the generator runs just fine at boot, but for some reason no matter what I try in my test it just doesn't seem to run (no mount units are generated, nothing relevant in the journal) and I can't reproduce that behaviour outside of tests. If I add a `machine.shell_interact()` to the test and run `systemctl daemon-reload` manually after boot then the generator runs and the mount units get picked up. I feel like I'm missing something about the test environment but I've spent far too much time on it and I'm totally out of ideas.

At least this test works (without reboot).
