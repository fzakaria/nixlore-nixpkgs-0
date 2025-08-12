From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypillowfight: 0.3.0-unstable-2024-07-07 -> 0.3.1
Date: Tue, 12 Aug 2025 20:15:42 +0000
Message-ID: <433141.c3180885173@nixpkgs.nixlore.dev>
In-Reply-To: <433141@nixpkgs.nixlore.dev>
References: <433141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433141#issuecomment-3180885173
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sarahec can you confirm that functionality that is tested by these tests still works as expected, despite failing on darwin architectures?

On further testing, the `swt` functionality is simply broken. The source uses 
```
#define _GNU_SOURCE // for qsort_r()
```
which means it expects GNU's set of non-POSIX libraries. But when we build this for nixpkgs, the Darwin `qsort` doesn't match the GNU one and the program segfaults.

So indeed, this is broken on Darwin.
