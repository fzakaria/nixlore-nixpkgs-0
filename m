From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove fetcherVersion = 1 and 2 from fetchPnpmDeps
Date: Thu, 26 Feb 2026 08:36:03 +0000
Message-ID: <494184.c3964997924@nixpkgs.nixlore.dev>
In-Reply-To: <494184@nixpkgs.nixlore.dev>
References: <494184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494184#issuecomment-3964997924
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking of a slower, passive migration where we only allow `fetcherVersion >= 3` for the upcoming `pnpm_11` and we remove the older versions when the majority of packages have migrated. This would take a few months or even years though as the packages/upstreams are not the fastest with migrating to the latest version. Instances with grep:
- `pnpm_8`: 19
- `pnpm_9`: 184 (first release is  Apr 16, 2024)
- `pnpm_10`: 139 (first release is  Jan 7, 2025)

I'm not against an active migration, but I think we should have a longer period of `fetchPnpmDeps` warning for older versions rather than throwing immediately. I think phasing out versions 1 and 2 can be in the same PR, the treewide is fine how you started it.

> make fetcherVersion = 3 default and remove need to specify it?

Please don't do this. The reason `fetcherVersion` was introduced in the first place is to allow us to modify the FOD output without having to regenerate hashes for all instances. Sure, we can control hashes inside nixpkgs (although mass hash changes for updates is [discouraged](https://github.com/NixOS/nixpkgs/pull/349093#issuecomment-2443595672)), but out of tree pnpm packages will break.
For the second fetcher version version (first time we wanted to modify it) it [solved a bug where the output was not reproducible](https://github.com/NixOS/nixpkgs/pull/422975) and this solution changed most existing hashes. 
So phasing out is out of the question, and even though it's +1 line for each package, I'd like to keep the version explicit otherwise from that change we'd need to assume the default is 3, maybe in the future we introduce a 4th version and make that the default, people who updated nixpkgs with default version 3 to default 4 will experience breakage, even if it's likely uncommon.

cc @Scrumplex
