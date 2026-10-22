From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: 1.19.2 -> 1.19.6
Date: Thu, 22 Oct 2026 20:28:51 +0000
Message-ID: <548135.c6350609503@nixpkgs.nixlore.dev>
In-Reply-To: <548135@nixpkgs.nixlore.dev>
References: <548135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548135#issuecomment-6350609503
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gepbird we should also include the [cryptomator/cryptomator@`1.19.4` (release)](https://github.com/cryptomator/cryptomator/releases/tag/1.19.4) release as it includes the security fix for:
> 
>     * Removed compromised eMudhra certs from app internal CA store

@bachp By only updating to 1.19.4 I don't think the eMudhra certs would be distrusted. We probably need to call a Java program that patches the certificates provided by the JDK: https://github.com/cryptomator/cryptomator/commit/62a0f41523d5e1818d76ef3e9b6f4560053f2445#diff-1457bdb3de6688b849f763f7a43bcd2d7fd1e055f783aa5a3c352ace6a61e0a7

However with https://github.com/NixOS/nixpkgs/pull/577093, it would be also distrusted.

I'd rather wait for the global Zulu fix because I don't have much time or expertise with certificates and therefore I don't know how to properly test that the certs were distrusted.
If you want, you can open a PR for 1.19.4 with the security fix.
