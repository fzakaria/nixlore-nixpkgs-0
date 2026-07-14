From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerdns-admin: fix reset password
Date: Tue, 14 Jul 2026 15:22:52 +0000
Message-ID: <534514.rc3580314060@nixpkgs.nixlore.dev>
In-Reply-To: <534514.rc3580060761@nixpkgs.nixlore.dev>
References: <534514@nixpkgs.nixlore.dev> <534514.rc3580060761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534514#discussion_r3580314060
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/powerdns-admin/0007-Fix-oidc.patch b/pkgs/by-name/po/powerdns-admin/0007-Fix-oidc.patch
> @@ -0,0 +1,48 @@
> [...]
> ++                'OIDC: unable to load server metadata ({}); '
> ++                'falling back to relative userinfo endpoint'.format(e))
> ++            oidc_metadata = {}
> ++
> ++        userinfo_endpoint = oidc_metadata.get('userinfo_endpoint')
> ++        try:
> ++            if userinfo_endpoint:
> ++                userinfo_resp = oidc.get(userinfo_endpoint, timeout=15)

Hi,

No, the `userinfo_endpoint` is not user-controllable, so this does not introduce a security vulnerability.
However, if OIDC is compromised or via a man-in-the-middle attack, it could indeed be exploited.
The fact remains that the library does exactly the same thing.
So, I am not doing anything more than `authlib`.

Best Regards
