From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] collision: 3.10.0 -> 3.11.0
Date: Thu, 16 Oct 2025 03:42:17 +0000
Message-ID: <452437.c3409048099@nixpkgs.nixlore.dev>
In-Reply-To: <452437@nixpkgs.nixlore.dev>
References: <452437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452437#issuecomment-3409048099
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build due to the use of newer Crystal APIs not present in 25.05

```
Dependencies are satisfied
Building: collision
Error target collision failed to compile:
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
Showing last frame. Use --error-trace for full trace.

In src/collision/functions/checksum.cr:33:19

 33 | @mt_context : Fiber::ExecutionContext::MultiThreaded = Fiber::ExecutionContext::MultiThreaded.new("worker-threads", 4)
                    ^-------------------------------------
Error: undefined constant Fiber::ExecutionContext::MultiThreaded

make: *** [Makefile:13: build] Error 1
```
