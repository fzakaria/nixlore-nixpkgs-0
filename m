From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/immich: grant postgres superuser to immich role
Date: Sun, 01 Nov 2026 18:14:25 +0000
Message-ID: <575596.r5729512934@nixpkgs.nixlore.dev>
In-Reply-To: <575596@nixpkgs.nixlore.dev>
References: <575596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575596#pullrequestreview-5729512934
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I do not agree with this. No application should have the super user permission on a shared PostgreSQL server.

IMO backups should be handled externally, not by Immich. Given this is a system-wide PostgreSQL, you should have a system-wide backup strategy and not something specific to Immich.

Regardless, if you assume the risk, you are free to give whatever permissions you want to the immich user, as you mentioned in your workaround. I just don't think this should be the default nor encouraged.

---

EDIT: also, the NixOS module takes care of everything else that requires the superuser permission already
