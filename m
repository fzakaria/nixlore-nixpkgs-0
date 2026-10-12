From: "blakesmith" <blakesmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] gotosocial: backport 2FA security fix from 0.22.2
Date: Mon, 12 Oct 2026 12:05:40 +0000
Message-ID: <572932.rc4247805706@nixpkgs.nixlore.dev>
In-Reply-To: <572932.patch.52e0128b9045@nixpkgs.nixlore.dev>
References: <572932@nixpkgs.nixlore.dev> <572932.patch.52e0128b9045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572932#discussion_r4247805706
X-GitHub-Login: blakesmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gotosocial/0001-bugfix-tighten-auth-requirements-for-mustUserFromSes.patch b/pkgs/by-name/go/gotosocial/0001-bugfix-tighten-auth-requirements-for-mustUserFromSes.patch
> @@ -0,0 +1,139 @@
> [...]
> + 	}
> +
> +@@ -75,7 +78,7 @@ func (m *Module) AuthorizeGETHandler(c *gin.Context) {
> +
> + 	// Everything looks OK.
> + 	// Start preparing to render the html template.
> +-	instance, errWithCode := m.processor.InstanceGetV1(c.Request.Context())
> ++	instance, errWithCode := m.processor.InstanceGetV1(ctx)

This hunk doesn't exist in upstream commit here: https://codeberg.org/superseriousbusiness/gotosocial/commit/15c856abd268c66dca2ba2d12d5d6d197436f66d. Doesn't look like [what's in gotosocial#main](https://codeberg.org/superseriousbusiness/gotosocial/src/branch/main/internal/api/auth/authorize.go#L44) looks up the instance anymore.

This should be safe: Just binding the existing context object from the request.
