From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudfoundry-cli: Add install check
Date: Wed, 23 Sep 2026 20:30:01 +0000
Message-ID: <565873.rc4086993578@nixpkgs.nixlore.dev>
In-Reply-To: <565873.patch.40edd9e09f77@nixpkgs.nixlore.dev>
References: <565873@nixpkgs.nixlore.dev> <565873.patch.40edd9e09f77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565873#discussion_r4086993578
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudfoundry-cli/package.nix b/pkgs/by-name/cl/cloudfoundry-cli/package.nix

```suggestion
"-X code.cloudfoundry.org/cli/v8/version.binaryBuildDate=1970-01-01"
"-X code.cloudfoundry.org/cli/v8/version.binaryVersion=${finalAttrs.version}"
```
I believe this is why the nixpkgs-gha build failed.  The `cf` program is actually outputing an incorrect version.

Note: This is addressed in another PR (see my comment).
