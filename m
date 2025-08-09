From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Sat, 09 Aug 2025 14:34:50 +0000
Message-ID: <426875.c3171177756@nixpkgs.nixlore.dev>
In-Reply-To: <426875@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#issuecomment-3171177756
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a clean way of handling the hub update branch? Right now, it's hard-coded to `v${cfg.package.version}` (unless `lib.mkForce` is used, I guess) in line 634 here: https://github.com/TornaxO7/nixpkgs/blob/cf632eed832bc3e5e1929d56b9fa0ac151821c49/nixos/modules/services/security/crowdsec.nix#L634

I updated nixpkgs, and CrowdSec is now at 1.6.11. This led to the service created by this module to stop working, since the CrowdSec hub doesn't have a v1.6.11 branch yet. Here's the link to an issue I opened upstream: https://github.com/crowdsecurity/hub/issues/1444.

The maintainer suggested I change the branch to `master`, and I verified that it worked (by changing that line to say `master` by default).
