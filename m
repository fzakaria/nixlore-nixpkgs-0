From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi: 26.05 8.1.4087.48 undefined symbol: av_dynamic_hdr_smpte2094_app5_to_t35
Date: Sat, 18 Jul 2026 18:07:18 +0000
Message-ID: <542284.c5012352234@nixpkgs.nixlore.dev>
In-Reply-To: <542284@nixpkgs.nixlore.dev>
References: <542284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542284#issuecomment-5012352234
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think:
- ~plain nixos-26.05 branch and `proprietaryCodecs = false` - fails with `/nix/store/5ipbfw8xqgyda7591h9kwr7rcv1x5n43-vivaldi-8.1.4087.48/bin/.vivaldi-wrapped: error while loading shared libraries: libffmpeg.so: cannot open shared object file: No such file or directory`~ [1]
- [542467](https://github.com/NixOS/nixpkgs/pull/542467) and `proprietaryCodecs = false` - **works**
- `proprietaryCodecs = true` fails with the original error in this bug report, regardless of whether [542467](https://github.com/NixOS/nixpkgs/pull/542467) is applied or not :(

**Edit:** [1] - this seems to have gone away after #543292 ? Either that or something else was wrong locally. I am more and more confused.
