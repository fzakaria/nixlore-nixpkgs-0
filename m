From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffoscope
Date: Sun, 28 Sep 2025 15:37:13 +0000
Message-ID: <446683.c3343771966@nixpkgs.nixlore.dev>
In-Reply-To: <446683@nixpkgs.nixlore.dev>
References: <446683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446683#issuecomment-3343771966
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I did a `git bisect` and it seems to have been caused by 2844be539b45d7697ad48063c2d68b03f75173a0 (systemd: 257.8 -> 257.9)

```
$ git bisect log
git bisect start
# status: waiting for both good and bad commits
# bad: [25e53aa156d47bad5082ff7618f5feb1f5e02d01] [Backport release-25.05] mosquitto: 2.0.21 -> 2.0.22 (#445162)
git bisect bad 25e53aa156d47bad5082ff7618f5feb1f5e02d01
# status: waiting for good commit(s), bad commit known
# bad: [376a79cda7f8e1e4040edb0aae82e88ce031f76a] Merge: [Backport release-25.05] nextcloud: 30.0.14 -> 30.0.15, 31.0.8 -> 31.0.9 (#444398)
git bisect bad 376a79cda7f8e1e4040edb0aae82e88ce031f76a
# status: waiting for good commit(s), bad commit known
# good: [5bb6983cc938bb40aa829d2ccf420ca7faacbd41] vscodium: 1.104.06114 -> 1.104.16282
git bisect good 5bb6983cc938bb40aa829d2ccf420ca7faacbd41
# good: [d42c8585c4e43bd6f027d1ea33a03c5e2cd7cc4e] [Backport release-25.05] Kernel updates for 2025-09-19 (#444389)
git bisect good d42c8585c4e43bd6f027d1ea33a03c5e2cd7cc4e
# good: [d70f6c35d8d23c6566f327f0d720588a0966576e] [Backport release-25.05] brave: 1.82.166 -> 1.82.170 (#444431)
git bisect good d70f6c35d8d23c6566f327f0d720588a0966576e
# good: [44b2f89a63e7fb5a0163a6b0fd0734efe1507e45] Merge staging-next-25.05 into staging-25.05
git bisect good 44b2f89a63e7fb5a0163a6b0fd0734efe1507e45
# bad: [e1c894d5ea648ead7597ff33b39f8f182bd5889c] Merge staging-next-25.05 into staging-25.05
git bisect bad e1c894d5ea648ead7597ff33b39f8f182bd5889c
# bad: [632bf963ccd987e757b5fff7b3addf5fb0b6fb3a] [Backport staging-25.05] systemd: 257.8 -> 257.9 (#441119)
git bisect bad 632bf963ccd987e757b5fff7b3addf5fb0b6fb3a
# good: [2f9605d8d6fb2749c56ff1fccb1a3eb3fdbef9b9] [Backport release-25.05] rundeck: 5.14.1 -> 5.15.0 (#440969)
git bisect good 2f9605d8d6fb2749c56ff1fccb1a3eb3fdbef9b9
# good: [459f5227c1e8971f9ea3a495883053d967f2951b] Merge staging-next-25.05 into staging-25.05
git bisect good 459f5227c1e8971f9ea3a495883053d967f2951b
# good: [d7064b7c21d8c403f01eb191e4ef43e5cf38b179] Merge staging-next-25.05 into staging-25.05
git bisect good d7064b7c21d8c403f01eb191e4ef43e5cf38b179
# good: [3b1d69555ddf3610014daa3dd7c620408bcc8e52] Merge staging-next-25.05 into staging-25.05
git bisect good 3b1d69555ddf3610014daa3dd7c620408bcc8e52
# good: [044032bf8d5e0c7cc9d2fcc83f6353305e476148] Merge staging-next-25.05 into staging-25.05
git bisect good 044032bf8d5e0c7cc9d2fcc83f6353305e476148
# good: [ca93f8799bb6397e1e45c5838dcc0e980b2811ff] Merge staging-next-25.05 into staging-25.05
git bisect good ca93f8799bb6397e1e45c5838dcc0e980b2811ff
# bad: [2844be539b45d7697ad48063c2d68b03f75173a0] systemd: 257.8 -> 257.9
git bisect bad 2844be539b45d7697ad48063c2d68b03f75173a0
# first bad commit: [2844be539b45d7697ad48063c2d68b03f75173a0] systemd: 257.8 -> 257.9
```
