From: "DDoSolitary" <DDoSolitary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-hypervisor: add SEV-SNP support
Date: Mon, 23 Nov 2026 21:32:36 +0000
Message-ID: <590802.c7114599111@nixpkgs.nixlore.dev>
In-Reply-To: <590802@nixpkgs.nixlore.dev>
References: <590802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590802#issuecomment-7114599111
X-GitHub-Login: DDoSolitary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think these should be turned on by default for everyone. Upstream has them disabled by default and I'd prefer to follow them here. If you want a build with these, they should be optional and enabled by overrides.

@adamcstephens I still believe that it is a good idea to enable them by default.

- They add new opt-in features, but don't change existing behavior. It is very unlikely that enabling them for everyone will break anything.
- As I have mentioned above, influence on build time and closure size in negligible.
- While upstream has these features disabled by default, they are still explicitly [tested in CI](https://github.com/cloud-hypervisor/cloud-hypervisor/blob/9ae3f0b7913e7482d1e7e1c920f188c6409c0d14/.github/workflows/ci.yaml#L608). Ubuntu also chooses to [enable them by default](https://git.launchpad.net/ubuntu/+source/cloud-hypervisor/tree/debian/rules?h=import/54.0-0ubuntu1#n13).
