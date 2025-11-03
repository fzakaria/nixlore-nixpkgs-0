From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: 1.4.1 -> 1.4.2
Date: Mon, 03 Nov 2025 21:39:37 +0000
Message-ID: <457337.c3482706872@nixpkgs.nixlore.dev>
In-Reply-To: <457337@nixpkgs.nixlore.dev>
References: <457337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457337#issuecomment-3482706872
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build error appears unrelated at first glance. The `ignored` tag is also a bit confusing as this line appears to be the last log line (and as such likely failure point). 

```
Running phase: pytestRemoveBytecodePhase
error (ignored): error: cannot unlink '"/private/tmp/nix-build-borgbackup-1.4.2.drv-1/tmpuhzlnq0v/input/appendflag"': Operation not permitted
```

My guess is that maybe the python packaging helpers have a bug here, as this phase (pytestRemoveBytecodePhase) is not something borgbackup overrides. The actual test before this phase also passes, so borgbackup itself was likely built correctly.
