From: "g-branden-robinson" <g-branden-robinson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: Add patch addressing performance regression
Date: Sun, 10 May 2026 18:26:19 +0000
Message-ID: <514498.c4416014945@nixpkgs.nixlore.dev>
In-Reply-To: <514498@nixpkgs.nixlore.dev>
References: <514498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514498#issuecomment-4416014945
X-GitHub-Login: g-branden-robinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After being thoroughly rebuked by upstream, I found a different fix, #518515

I wouldn't say you were thoroughly rebuked.  You were partially rebuked.

Here are some helpful things you could have done in [your Savannah ticket](https://savannah.gnu.org/bugs/?68326) but didn't:

* Link to this PR.
* Mention that the problem was one you'd been working on with others for a couple of weeks.
* Tell the poor benighted souls who maintain software and don't run NixOS what "configuration.nix" **is**.

Instead, as I noted in the ticket, your way of introducing the problem was to riff on a different _groff_ ticket raised by Arch Linux users who consciously used contrived input (25 copies or so of the _gcc_ man page) to provoke (as it turned out) a poor memory allocation strategy of long tooth--dating back over 30 years, not just to _groff_ 1.23.0--in _grotty_ that caused a lot of thrashy trapping into the kernel.

Here is how you characterized the issue:

>   I am still observing a regression over groff 1.23 on the metric of time-to-first-byte, i.e. how long you have to wait when issuing a man command on a very long document before your pager starts rendering anything.  I determined that the root cause of this is the same as [#68145](https://savannah.gnu.org/bugs/?68145), that following the changes to the man macros

But that's not the same root cause.  The root cause of [Savannah #68145](https://savannah.gnu.org/bugs/?68145) was clumsy use of heap memory allocation.

Moreover, if you'd been "thoroughly rebuked", I'd have closed the ticket as "Rejected".  Instead, I left it in "Need Info" state awaiting your feedback.  Can I expect any?
 
> This adjusts configuration.nix to be less pathological. It can be merged to master directly and it cuts startup times to a reasonable amount even without this patch.

Readers might be interested in my proposed workaround.  First, your statistics:

```
1.23.0:
real 0m0.013s
user 0m0.010s
sys 0m0.012s

1.24.1:
real 0m53.468s
user 0m14.779s
sys 0m41.223s

master:
real 0m2.545s
user 0m3.077s
sys 0m0.171s

master + attached patch:
real 0m0.110s
user 0m0.130s
sys 0m0.017s
```

GBR's workaround, with no patches necessary:

```
$ time nroff -Ww -r cR=0 -man configuration.nix.5 | head > /dev/null
real    0m0.028s
user    0m0.028s
sys     0m0.007s
```

Anyway, if you or someone else from the NixOS community can tell me whether you've decided to abandon [Savannah #68236](https://savannah.gnu.org/bugs/?68326), I'd appreciate it.

Happy hacking!
