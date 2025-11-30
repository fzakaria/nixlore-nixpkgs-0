From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemminx: Add Java crypto module for ECC HTTPS
Date: Sun, 30 Nov 2025 16:15:01 +0000
Message-ID: <465985.c3592767209@nixpkgs.nixlore.dev>
In-Reply-To: <465985@nixpkgs.nixlore.dev>
References: <465985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465985#issuecomment-3592767209
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa There is nothing special about lemminx. I just have not thought about adding this for all Maven packages. The only required precondition is that the `jvmArgs` must be passed **before** the `-jar <your jar>` argument.

Currently, most Java apps use the `maven.buildMavenPackage` function and override the installPhase and wrap the jar with `makeWrapper`. If you see an easy way to generalize this for all Java apps, that would be even better. I just had this simple change laying around in my nixos config and wanted to upstream it.
