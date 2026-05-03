From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: don't leak occ commands to journal
Date: Sun, 03 May 2026 09:50:28 +0000
Message-ID: <515392.c4365888547@nixpkgs.nixlore.dev>
In-Reply-To: <515392@nixpkgs.nixlore.dev>
References: <515392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515392#issuecomment-4365888547
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My understanding is that systemd unit configuration is basically assumed public. So secret contents in ExecStart= (which is where commands for systemd-run end up) kinda just inherently doesn't make sense.

That matches what I said in my commit message though, the usage is inherently not a good idea. However, the exposure is transient (`--collect`, cmdline is only readable while the process is running). The whole fix is based on the premise that persisting this into the journal is strictly worse.

> The cmdline is also being recorded by journald, you just don't see it by default. Remember, journald has a binary format with a bunch of additional metadata.

Riiight, good to know that the command is actually being recorded here.

@provokateurin I'm beginning to wonder if there's much left we can do except for adding this to the manual. wdyt?
