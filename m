From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hickory-dns: Enable systemd and prometheus-metrics features
Date: Mon, 20 Apr 2026 16:05:35 +0000
Message-ID: <511575.r4141433445@nixpkgs.nixlore.dev>
In-Reply-To: <511575@nixpkgs.nixlore.dev>
References: <511575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511575#pullrequestreview-4141433445
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think we only need to test with one resolver (e.g. only `resolve` or `kdig`, but probably not both). otherwise we're blurring the line between testing the nixos service/integration, v.s. testing hickory-dns's internals.

also that parsing of `resolve`'s output looks fragile/liable to break across any update to the package should they change the formatting. i wouldn't parse that unless there's some flag to ask for machine-readable output.
