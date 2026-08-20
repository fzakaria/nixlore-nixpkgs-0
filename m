From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pdfium: init at 7749; pdfium-binaries: alias to pdfium; pdfium-binaries-v8: drop
Date: Thu, 20 Aug 2026 00:58:35 +0000
Message-ID: <513864.c5349863006@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864#issuecomment-5349863006
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 thanks for the ping.

I think in general we should get this in - it's not great we still carry unofficial binaries into closures of services like DocuSeal - but I need someone to work with me on the review side. I can't unilaterally force this in. Are you interested in helping with reviews here?

---

I was considering simplifying the package somewhat. Maybe it would help to build confidence in the package for reviewers and myself.

First, there's probably no good reason to have three flavors (v8 was added mechanically to reflect the original binaries semantic split). Full is quite close to v8 and can cover for both.

Second, I want to revisit how big of an impact on closure size the addition of v8 engine really is. Maybe it's acceptable to have a single flavor. That would reduce the number of conditionals added to cover all these flavors significantly.

Testing wise, we should probably add some passthrus, both specific to this package as well as from consuming services like docuseal.

Anything that stands out for you that we should take care of?
