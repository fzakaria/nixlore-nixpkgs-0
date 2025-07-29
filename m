From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alfaview: add xcb-util-cursor dependency
Date: Tue, 29 Jul 2025 15:28:04 +0000
Message-ID: <429348.c3133038121@nixpkgs.nixlore.dev>
In-Reply-To: <429348@nixpkgs.nixlore.dev>
References: <429348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429348#issuecomment-3133038121
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The purpose of this PR is to allow `nixpkgs-review` to succeed.

This package builds, because it does not build anything.
It takes a precompiled binary and puts it in the output folder.

The problem is, the binary is linked against `libxcb-cursor.so.0`.
While it can't affect your build, it might still impose runtime problems.

Which is why `nixpkgs-review` fails without this patch.
You can verify this by running it on the PR I opened this morning, before I knew `nixpkgs-review`.

There's another approach we might take.
If we knew that `libxcb-cursor.so.0` was unused and only linked by mistake, we could add it to the respective ignore list of `autoPatchelf`.

But as I do not have access to the sources, I cannot guarantee that :)
