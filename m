From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: iwd with eduroam using EAP-TLS - tracking
Date: Thu, 05 Nov 2026 20:45:28 +0000
Message-ID: <583203.c6668924500@nixpkgs.nixlore.dev>
In-Reply-To: <583203@nixpkgs.nixlore.dev>
References: <583203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583203#issuecomment-6668924500
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a clear-cut kernel bug. The default value of `crypto.af_alg_restrict = 1` was explicitly [meant to not break IWD](https://github.com/torvalds/linux/commit/2f204fe718f5bf519013cc2536ad7bb2cbb51661), but their hardcoded allowlist for CAP_NET_ADMIN processes excludes IWD's required algorithm `gcm(aes)`.

For now, I think that we need to patch the kernel so that we don't force users to choose between breaking their IWD and the security implications of setting `crypto.af_alg_restrict = 0`. I will open a PR shortly.
