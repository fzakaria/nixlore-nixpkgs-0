From: "Freax13" <Freax13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcpcd: 10.3.2 -> 10.5.2
Date: Sat, 14 Nov 2026 08:29:59 +0000
Message-ID: <562813.c6874556573@nixpkgs.nixlore.dev>
In-Reply-To: <562813@nixpkgs.nixlore.dev>
References: <562813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562813#issuecomment-6874556573
X-GitHub-Login: Freax13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Freax13 I think changing the module would be better for a followup PR on second thought. I think adding this to the release notes makes more sense:
>
> `dhcpcd` has been updated to 10.5, which hardens its control socket ([CVE-2026-56117](https://nvd.nist.gov/vuln/detail/CVE-2026-56117)). The world-accessible `/run/dhcpcd/unpriv.sock` is gone and `/run/dhcpcd/sock` is only accessible to the `dhcpcd` user, so unprivileged users can no longer query dhcpcd (e.g. `dhcpcd -U`, `dhcpcd --dumplease`). To grant a group access, set `readgroup <group>` (read-only) or `controlgroup <group>` in **and** add the group to `systemd.services.dhcpcd.serviceConfig.SupplementaryGroups`. Without the latter dhcpcd fails to start.

Thanks! Added.

> Also, a couple of small nits (non-blocking imo):
>
> Instead of using `sha256`, use `hash`, and instead of using `rev`, use `tag`. If you're adding the release note then might as well make these changes.

Done.
