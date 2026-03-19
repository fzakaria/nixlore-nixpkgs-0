From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/facter: better defaults for Intel graphics
Date: Thu, 19 Mar 2026 09:12:26 +0000
Message-ID: <498208.c4088771277@nixpkgs.nixlore.dev>
In-Reply-To: <498208@nixpkgs.nixlore.dev>
References: <498208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498208#issuecomment-4088771277
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right — `i915.enable_guc=3` is only relevant for the i915 kernel module, which is used by pre-Xe Intel GPUs (Sandy Bridge through Comet Lake). Xe graphics uses the `xe` kernel module instead, which has its own GuC/HuC firmware loading mechanism.

I should add `needsI915` to the condition, so the kernel param is only applied when actually using the i915 module. Let me update the code.
