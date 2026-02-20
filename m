From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonar/radarr: fix darwin sandbox build
Date: Fri, 20 Feb 2026 19:25:45 +0000
Message-ID: <491217.c3936680891@nixpkgs.nixlore.dev>
In-Reply-To: <491217@nixpkgs.nixlore.dev>
References: <491217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491217#issuecomment-3936680891
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In any case, I've got a trivial repro just using `TcpClient` in a test program.  I think what's happening is that it's binding a dual-mode ip6 socket and connecting to `::ffff:127.0.0.1`. The sandbox considers that a remote address, because presumably it only considers ::1 and 127.0.1 to be local.

```
(allow network* (remote ip6 "*:*"))
```

seems to work, which is consistent with that theory.
