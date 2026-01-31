From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fix pkgsStatic on aarch64-darwin
Date: Sat, 31 Jan 2026 20:39:10 +0000
Message-ID: <484571.c3829301490@nixpkgs.nixlore.dev>
In-Reply-To: <484571@nixpkgs.nixlore.dev>
References: <484571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484571#issuecomment-3829301490
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As I've stated before, in general, I'm not in favor of appeasing build systems in this manner.

I assume that was in #383165 - but the change proposed there was *a lot* different. That PR actually pretended native for the cross case, which is not the case here.

This PR has two changes:
- The change to the *default* value for `enableTerminfo`. The user can always override this. This also only extends the already existing hack, which has been fixed upstream for later versions - so this is going to go away in the future anyway.
- The change to targetPrefix. We already have a TODO there to make this unconditional. This means that any change that uses the targetPrefix in *more* cases than before is actually the *right* direction. (Edit: This logic is flawed, because this change actually uses the target prefix in *fewer* cases)

Thus, I think this PR is entirely fine.
