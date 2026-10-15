From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chicken: Run egg tests in installCheckPhase
Date: Thu, 15 Oct 2026 11:03:28 +0000
Message-ID: <573155.c6190534850@nixpkgs.nixlore.dev>
In-Reply-To: <573155@nixpkgs.nixlore.dev>
References: <573155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573155#issuecomment-6190534850
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nagy Alright, pushed your commit and my follow-up to fix the override issue (I think keeping the history is worthwhile for educational purposes alone!). As you can see, the secret ingredient is `finalAttrs.finalPackage` which I learned about just through this issue! Note how the final diff is even smaller now :raised_hands:  

For some reason, a few eggs are now failing to build again. The `tick` failure was just a flaky test (re-running it manually fixed it) but e.g. `srfi-27` is properly broken now (also with just your commit). Will try to get to the bottom of this one, too.
