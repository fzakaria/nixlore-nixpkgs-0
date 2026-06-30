From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stremio-linux-shell: 1.0.0-beta.13 -> 1.0.2
Date: Tue, 30 Jun 2026 19:55:06 +0000
Message-ID: <534711.c4847412171@nixpkgs.nixlore.dev>
In-Reply-To: <534711@nixpkgs.nixlore.dev>
References: <534711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534711#issuecomment-4847412171
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is this ok to backport?
> 
> For leaf packages i generally defer to the maintainer on this question. If you think backporting this is beneficial to users on stable, then go ahead. This is an interactive user application as opposed to som some scripted/unattended CI/CLI tool, so the threshold for change in behavior is a lot more lenient

Thanks! In that case, I'm going to backport because I think the benefits of backporting outweigh the potential trouble a switch to the webkitgtk rewrite could cause (if any). By backporting:

- We avoid breaking stremio extensions when updating CEF (for which I did some digging but haven't found a solution yet).
- We ship a version that's actively supported upstream.

I'll leave the backport PR open for a week in case anybody has objections. If worse comes to worst, we can revert on stable.
