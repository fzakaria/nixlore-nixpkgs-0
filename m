From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add ECH options and config gen support
Date: Sun, 18 Oct 2026 20:57:24 +0000
Message-ID: <573085.c6255057108@nixpkgs.nixlore.dev>
In-Reply-To: <573085@nixpkgs.nixlore.dev>
References: <573085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573085#issuecomment-6255057108
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure I see the value in the auto-rollout if you need to SSH into the machine to derive the DNS record's value by hand afterwards. @leona-ya wdyt?

- No knowledge of OpenSSL CLI required
- ECH only takes effect once published to DNS
- Free choice between state and managed secret

> For me this would have the benefit that we don't need any more options for this (and people just can implement it themselves in httpConfig = ...).

The benefit is wrapping the key management needed as described above. If that is not sufficient to stand by itself and pollutes the option namespace too much, that is your perogative to decide.

I see ECH in the options list as a simple way to nudge people to enable it, if it doesn't look too complicated.
