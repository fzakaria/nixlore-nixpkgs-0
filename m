From: "iainlane" <iainlane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: support EROFS store image compression
Date: Tue, 10 Nov 2026 09:38:44 +0000
Message-ID: <583821.c6764012142@nixpkgs.nixlore.dev>
In-Reply-To: <583821@nixpkgs.nixlore.dev>
References: <583821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583821#issuecomment-6764012142
X-GitHub-Login: iainlane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the use case for this optimization? If it's linux builders for macOS (since you mentioned vzvm), this seems like relatively minor savings (400MB disk space at peak for a builder that routinely grows to like 40GB or more).
> 
> Or are you envisioning this being useful elsewhere?

Thanks for the question!

Yeah, I was testing/verifying the general change in this PR with vzvm, that's right.

The broader project I'm experimenting with is generating and distributing Nix-based systems as EROFS layers. For that use case, the immutable image itself is an artefact whose size matters. There are also interesting cases where the system itself is immutable.
