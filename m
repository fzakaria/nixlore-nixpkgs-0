From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pspy: init at 1.2.1
Date: Sat, 29 Nov 2025 07:31:20 +0000
Message-ID: <465624.r3520541373@nixpkgs.nixlore.dev>
In-Reply-To: <465624@nixpkgs.nixlore.dev>
References: <465624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465624#pullrequestreview-3520541373
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM so far (will approve after the `commit.hash` small issue is fixed)

An improvement, would be to add all architectures supported (32 bits) and all variants (smallest binaries).

There is AFAIK (pspy32s, pspy32, pspy64, pspy64s) :
https://github.com/user-attachments/assets/10074281-e9ad-4817-93f8-217b2c60efa9

This could be done in a follow-up PR or using a default flag set maybe something like `With32BitSupport ? false` `WithSmall64BitVersion ? false` inside the top imports statement of the derivation so that someone who needs 32 bit version could override the `pspy` package.

Something like : `override.pspy {withSmall64BitVersion = true; with32BitSupport = true; };` ⇒ this would provide 2 binaries in the bin folder of `pspy`.

EDIT : Sorry for the approval and then further reviewing, I will proceed with caution next time, to fully review before approving the PR, I would just like to see that the `commit.hash` is carried out, before I can approve this PR.

Reviewed-by: AkechiShiro <AkechiShiro@users.noreply.github.com>
