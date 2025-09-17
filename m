From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: use freeformType
Date: Wed, 17 Sep 2025 14:53:32 +0000
Message-ID: <443744.c3303395290@nixpkgs.nixlore.dev>
In-Reply-To: <443744@nixpkgs.nixlore.dev>
References: <443744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443744#issuecomment-3303395290
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tnias The NixOS test fails because of AppArmor, everything else works.

Yes, thanks for the heads-up. I just tried it locally and the apparmor "DENIED" logs already fail the `nixosTests.miniflux` on test nixpkgs master. This failure is unrelated to your change.

```
audit: type=1400 audit(1758118271.476:3): apparmor="DENIED" operation="open" class="file" profile="/nix/store/1g40y5593kh65wfmv9jm70gdwdx5fj6m-miniflux-2.2.12/bi
n/miniflux" name="/proc/874/mountinfo" pid=874 comm="miniflux" requested_mask="r" denied_mask="r" fsuid=64274 ouid=64274
```

It looks like it is related to the new golang behaviour around "Container-aware GOMAXPROCS" introduced in golang version 1.25.0.

Release notes: https://tip.golang.org/doc/go1.25#container-aware-gomaxprocs

> At startup (defaultGOMAXPROCSInit), we read /proc/self/cgroup and /proc/self/mountinfo to find our current CPU cgroup and open its limit file(s), which remain open for the entire process lifetime. We periodically read the current limit by  rereading the limit file(s) from the beginning.
> 
> https://github.com/golang/go/blob/go1.25.0/src/runtime/cgroup_linux.go#L13

I will attempt to fix it, when I find the time (likely at the weekend).

---

UPDATE: My PR is https://github.com/NixOS/nixpkgs/pull/444413
