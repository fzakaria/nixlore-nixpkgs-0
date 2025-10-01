From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: fix the buildEnv if extensionName is not present for an extension
Date: Wed, 01 Oct 2025 12:19:28 +0000
Message-ID: <447422.c3356052056@nixpkgs.nixlore.dev>
In-Reply-To: <447422@nixpkgs.nixlore.dev>
References: <447422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447422#issuecomment-3356052056
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am sorry. This was a usage error on my part. But i still would like to explain how it happened:
- In my flake, i was using `with pkgs;` and php.buildEnv with `({ enabled, all }: enabled ++ (with all; [` before listing all the needed extensions.
- One of the extensions was not in the php extensions list but in the pkgs list. So it didnt give an `undefined variable` error. I assumed that all the needed extensions were present in the nixpkgs.
- So i look up which extensions are missing extensionName. (Nearly all of them. But as @Ma27 pointed this isnt needed)
- In my arrogance, I thought i could contribute a solution without being more careful.

Anyways, thanks a lot php team for your contributions.

cheers.
