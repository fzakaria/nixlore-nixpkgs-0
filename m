From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord packages now depend on insecure OpenSSL 1.1
Date: Mon, 04 May 2026 19:08:07 +0000
Message-ID: <513122.c4373748837@nixpkgs.nixlore.dev>
In-Reply-To: <513122@nixpkgs.nixlore.dev>
References: <513122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513122#issuecomment-4373748837
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime we could patch out the OpenSSL 1.1 dependency by making `autoPatchelfHook` ignore the missing dependency, which to me seems fine as the `libssl.so.1.1` and `libcrypto.so.1.1` libraries that the `discord_dispatch.node` binary is linked to isn't actually used in practice. Something like this? https://github.com/dtomvan/nixpkgs/commit/8bf1af18c1fd9444e307a59d4880e995b4ab8301
