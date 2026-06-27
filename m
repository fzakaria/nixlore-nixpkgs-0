From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_8, pnpm_9: mark insecure
Date: Sat, 27 Jun 2026 09:01:12 +0000
Message-ID: <535905.c4816251592@nixpkgs.nixlore.dev>
In-Reply-To: <535905@nixpkgs.nixlore.dev>
References: <535905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535905#issuecomment-4816251592
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also think this is a good opportunity for figuring out which packages aren't used or maintained anyway and drop them rather then keep wasting time fixing them every so often.

Where we got no response from maintainers, I agree with this.

For maintained packages, how are we supposed to fix this?
Pnpm lockfiles are quite big, one of the bigger ones I've seen is 38k lines and 1.3M. Vendoring them (whether we include the new lock file or write it as a patch), would go against https://github.com/NixOS/nixpkgs/issues/327064.
I've checked some of these packages and usually upstreams just forget about keeping pnpm up to date (or their whole project in which case we may consider dropping them).

If we want to mark them as insecure the only other option right now I see is forking upstream projects.

>  We should probably use an override to mark the package insecure but to not break all the applications that are using it via vendoring as broken when backporting this.

I'm not sure if I understand it, do you mean that for each package depending on `pnpm_8` and `pnpm_9`, we should override pnpm to remove `meta.knownVulnerabilities` from them? I'm not sure how it would work the other way around.
