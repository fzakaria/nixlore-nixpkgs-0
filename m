From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Sat, 25 Jul 2026 20:42:18 +0000
Message-ID: <537215.c5080497842@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-5080497842
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuilt and verified the new head (e0fb7be) on x86_64-linux (live NixOS install):

- Build succeeds; `claude-desktop --version` → `1.24012.9`.
- The only content delta vs the previous head 76c9e84 (which I E2E-tested above, Cowork VM included) is `qemu` → `qemu_kvm`: the closure now carries `qemu-host-cpu-only-11.0.1` instead of the full `qemu-11.0.1`, shrinking the runtime closure from 3.9 GiB to 3.3 GiB. Since the Cowork VM smoke test already ran with `accel=kvm`, `qemu_kvm` covers that path unchanged. `OVMF-202605-fd` and `virtiofsd-1.13.3` are still resolved from the store as expected.
- Maintainer entries in e0fb7be look correct — confirming mine: `ooonea`, githubId 35407790.

LGTM — thanks @minegameYTB!
