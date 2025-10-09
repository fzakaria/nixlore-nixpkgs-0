From: "usovalx" <usovalx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Add /run/wrappers/bin to the script PATH. Some commands (e.g. smart) rely on being able to run sudo
Date: Thu, 09 Oct 2025 23:58:03 +0000
Message-ID: <450151.c3387817342@nixpkgs.nixlore.dev>
In-Reply-To: <450151@nixpkgs.nixlore.dev>
References: <450151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450151#issuecomment-3387817342
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears zfs calls these tools with sanitized PATH, which in retrospect doesn't play nice with NIX:
https://github.com/openzfs/zfs/blob/master/lib/libzfs/libzfs_util.c#L2275-L2292
https://github.com/openzfs/zfs/blob/master/lib/libzfs/libzfs_util.c#L2306

Any objections to work it around by providing trampoline scipts that will launch either whatever given system uses as `sudo`, or just attempt to launch it directly?
