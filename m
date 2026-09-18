From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] patch-shebangs.sh: fail / warn on unpatched shebangs
Date: Fri, 18 Sep 2026 11:53:50 +0000
Message-ID: <564161.c5729598202@nixpkgs.nixlore.dev>
In-Reply-To: <564161@nixpkgs.nixlore.dev>
References: <564161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564161#issuecomment-5729598202
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even before `strictDeps` dropped bash, there were probably cases where e.g. python3 shebangs were left unpatched.

Yes, for sure.
 
> I agree with the direction of the series; I wonder how you would roll such a change out. We can't do it as part of `strictDeps`, and we can't enable it by default without some transition period. It sounds like maybe a `strictXXX` flag approach would be fitting here (even if mildly irritating - having to deal with all the `strict` flags...) Wonder what are your thoughts on the practicalities.

There have been a lot more edge cases than I expected (as can be seen from the commits so far), and I'm not too happy about the workarounds I've implemented for some of them. So we indeed need something for migration and maybe also a permanent escape hatch. `(no)strictShebangs` seems annoying but reasonable.

I'm not planning on carrying this forward myself though - I've been spending too much time on nixpkgs lately as-is, and I still have some open `strictDeps`/`structuredAttrs` PRs that I want to finish up. I initially just want to fix any regressions caused by the recent `strictDeps` (and any other trivial issues I encounter on the way).
