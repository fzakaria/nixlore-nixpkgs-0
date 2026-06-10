From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot.tmp: also clean /var/tmp on boot when cleanOnBoot is set
Date: Wed, 10 Jun 2026 22:33:06 +0000
Message-ID: <523600.c4675295313@nixpkgs.nixlore.dev>
In-Reply-To: <523600@nixpkgs.nixlore.dev>
References: <523600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523600#issuecomment-4675295313
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not convinced that this is actually better. Currently we have the upstream-provided file, and we are overriding a single entry from it, using the lexicographic ordering that's described in the `tmpfiles.d` manpage.
If upstream adds new rules later, we get them automatically, with minimal maintenance churn.

Your suggestion vendors the file, just to silence one harmless warning in the journal.

I don't think the added complexity and potential future maintenance churn justify the marginal improvement here.
