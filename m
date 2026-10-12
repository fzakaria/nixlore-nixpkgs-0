From: "blakesmith" <blakesmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] gotosocial: backport 2FA security fix from 0.22.2
Date: Mon, 12 Oct 2026 11:56:21 +0000
Message-ID: <572932.rc4247727545@nixpkgs.nixlore.dev>
In-Reply-To: <572932.patch.52e0128b9045@nixpkgs.nixlore.dev>
References: <572932@nixpkgs.nixlore.dev> <572932.patch.52e0128b9045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572932#discussion_r4247727545
X-GitHub-Login: blakesmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gotosocial/0001-bugfix-tighten-auth-requirements-for-mustUserFromSes.patch b/pkgs/by-name/go/gotosocial/0001-bugfix-tighten-auth-requirements-for-mustUserFromSes.patch
> @@ -0,0 +1,139 @@
> [...]
> +-		userID, ok = s.Get(key).(string)
> +-		if ok && userID != "" {
> +-			// Got it.
> +-			break
> +-		}
> +-	}
> +-
> ++	userID, _ := s.Get(key).(string)

This differs from upstream commit here: https://codeberg.org/superseriousbusiness/gotosocial/commit/15c856abd268c66dca2ba2d12d5d6d197436f66d

But matches what's in main here: https://codeberg.org/superseriousbusiness/gotosocial/src/branch/main/internal/api/auth/util.go#L54.

👍
