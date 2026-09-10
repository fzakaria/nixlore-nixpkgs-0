From: "RumBugen" <RumBugen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: coredns
Date: Thu, 10 Sep 2026 07:05:13 +0000
Message-ID: <498770.c5614546154@nixpkgs.nixlore.dev>
In-Reply-To: <498770@nixpkgs.nixlore.dev>
References: <498770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498770#issuecomment-5614546154
X-GitHub-Login: RumBugen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue seems to be resolved in the CoreDNS code base: https://github.com/coredns/coredns/pull/8206. The test now uses a dynamic port and retries until the readiness endpoint is available. Nixpkgs currently packages CoreDNS 1.14.6, which incorporates the fix. The update was implemented in https://github.com/NixOS/nixpkgs/pull/542492. Therefore, disabling the TestReloadUnreadyPlugin is no longer necessary. I also rebuilt the current package locally with checks enabled. The reported test failure could not be reproduced with the newer version.
