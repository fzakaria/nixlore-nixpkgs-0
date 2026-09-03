From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Thu, 03 Sep 2026 02:14:49 +0000
Message-ID: <557896.c5519289382@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#issuecomment-5519289382
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m already using `mkdir -p`, so I don’t know why this is failing. I’ve tried changing how I copy the file to specify the full target path with name (instead of just the directory name), but I’m not really able to test it.

That’s what I get for working in a hurry. It was already specifying the full path. The problem is that `$static/include/swift/bridging` is a file while `$static/include/swift/Bridging` is a folder. We probably don’t need the former header, but I added a workaround to avoid the conflict on case-insensitive filesystems.

I also rebased to fix the conflict, which unfortunately means building requires a full bootstrap again.
