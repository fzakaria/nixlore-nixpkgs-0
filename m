From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] context7-mcp: init at 2.1.4
Date: Thu, 19 Mar 2026 14:55:11 +0000
Message-ID: <501304.c4090721241@nixpkgs.nixlore.dev>
In-Reply-To: <501304@nixpkgs.nixlore.dev>
References: <501304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501304#issuecomment-4090721241
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `context7-mcp` doesn't works:

The culprit was the pruning... I took the time to revamp the install phase too, so I am not manually copying the paths all over the place... Should be more consistent!

I also added an install check. Since the mcp part doesn't have a `--version` or `-v` flag, I had to do it manually... But if https://github.com/upstash/context7/issues/2284 ever gets merged, maybe we can resort to a simple [`versionCheckHook`](https://nixos.org/manual/nixpkgs/stable/#versioncheckhook).
