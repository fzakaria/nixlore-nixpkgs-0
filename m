From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-box: set CGO_ENABLED=0
Date: Mon, 19 Jan 2026 01:25:00 +0000
Message-ID: <481234.c3766022654@nixpkgs.nixlore.dev>
In-Reply-To: <481234@nixpkgs.nixlore.dev>
References: <481234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481234#issuecomment-3766022654
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jys1670 
https://github.com/SagerNet/sing-box/blob/dev-next/docs/installation/build-from-source.md specifies which features require CGO and the Nix build does not use any of them:

 - Darwin CCM (build tag `with_ccm` - not used)
 - embedded Tor (build tag `with_embedded_tor` - not used)
 - NaiveProxy outbound support  (build tag `with_naive_outbound` - not used)

About local DNS thing. CGO only affects local DNS behavior on platforms where `net.Resolver` uses system APIs (notably Android, per the legacy DNS docs). On most non‑Darwin platforms, local DNS uses `resolv.conf` or `systemd‑resolved` and does not depend on CGO; on Darwin, CGO can change resolver behavior in the fallback path but isn't strictly required.
