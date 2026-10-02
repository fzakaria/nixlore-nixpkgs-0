From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] knot-resolver_6: 6.4.2 -> 6.5.0
Date: Fri, 02 Oct 2026 08:13:20 +0000
Message-ID: <569096.c5947972259@nixpkgs.nixlore.dev>
In-Reply-To: <569096@nixpkgs.nixlore.dev>
References: <569096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569096#issuecomment-5947972259
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤔  when used from the service, there might be some minor issue:
```
Oct 02 10:08:56 hostname knot-resolver[57182]: 2026-10-02 10:08:56,673 launcher[57182]: [NOTI] knot_resolver.launcher: Starting Knot Resolver 6.5.0...
Oct 02 10:08:56 hostname knot-resolver[57182]: 2026-10-02 10:08:56,688 launcher[57182]: [WARN] knot_resolver.launcher: Unable to find libc; cannot disable THP (Transparent Huge Pages).
```
but it shouldn't be a blocking one, as disabling THP for our processes is a new improvement in this release.

It's just `ctypes.util.find_library("c")` failing, so the syscall can't be performed.  Weird that it does pass outside a systemd service for me.
