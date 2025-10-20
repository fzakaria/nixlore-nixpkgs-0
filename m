From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin{,-web}: 10.10.7 -> 10.11.0
Date: Mon, 20 Oct 2025 16:00:27 +0000
Message-ID: <453777.c3422732754@nixpkgs.nixlore.dev>
In-Reply-To: <453777@nixpkgs.nixlore.dev>
References: <453777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453777#issuecomment-3422732754
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd say we might want to just delay this until after 25.11

@K900 I'm not completely sure we should, upstream mentions security fixes that are part of 10.11.0

> This release also fixes several security bugs, both for ourselves and from upstream projects like DotNET. We do recommend upgrading to 10.11.0 **as soon as possible**.

---

@antifuchs I like the idea of adding a check that the user was on 10.10.7, I'll look into that.

About adding a `jellyfin_10_10` / `jellyfin_10_11` package, I'd argue that upgrading to NixOS 25.11 is the user choosing to upgrade their software, which may include major change. I've tried that route for the NetBox package, and it's always a mess from nixpkgs' side without tangible benefits (and we're always marking the previous version as insecure since it's end-of-life, so the user has to add to `nixpkgs.config.permittedInsecurePackages`, else the upgrade doesn't build)

I think I can improve the release note message by:

- Putting it in the "Breaking changes" section (even if it technically isn't)
- Tell the user to be ready for hour-long migrations and to not interrupt the process

We're always telling users to read the release notes carefully when upgrading, after all
