From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] patch-shebangs.sh: fail / warn on unpatched shebangs
Date: Fri, 18 Sep 2026 00:06:45 +0000
Message-ID: <564161.c5722941602@nixpkgs.nixlore.dev>
In-Reply-To: <564161@nixpkgs.nixlore.dev>
References: <564161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564161#issuecomment-5722941602
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the falling-off of bash from default buildInputs is just a trigger and `/bin/sh` shebangs that resulted from this falling-off are just a symptom - the root of the issue being that stdenv is - perhaps too - forgiving to allow unpatched shebangs in packaged scripts. Even before `strictDeps` dropped bash, there were probably cases where e.g. python3 shebangs were left unpatched.

I agree with the direction of the series; I wonder how you would roll such a change out. We can't do it as part of `strictDeps`, and we can't enable it by default without some transition period. It sounds like maybe a `strictXXX` flag approach would be fitting here (even if mildly irritating - having to deal with all the `strict` flags...) Wonder what are your thoughts on the practicalities.
