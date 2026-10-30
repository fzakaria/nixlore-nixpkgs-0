From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: fix system CA path
Date: Fri, 30 Oct 2026 01:45:15 +0000
Message-ID: <579209.r5707101525@nixpkgs.nixlore.dev>
In-Reply-To: <579209@nixpkgs.nixlore.dev>
References: <579209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579209#pullrequestreview-5707101525
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've investigated how NetworkManager uses system_ca_path a little and verified that the PR makes sense, in that the default value of `/etc/ssl/certs` for `system_ca_path` is not usable for NetworkManager as is since it expects a directory of certificates if `system_ca_path` is a directory.

Note: The system CA path is only used for 802.1x auth inside NetworkManager, as far as I can tell.
