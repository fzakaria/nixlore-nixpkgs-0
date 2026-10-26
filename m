From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: add withUpki option
Date: Mon, 26 Oct 2026 15:05:36 +0000
Message-ID: <578400.c6419418726@nixpkgs.nixlore.dev>
In-Reply-To: <578400@nixpkgs.nixlore.dev>
References: <578400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578400#issuecomment-6419418726
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the attached patch is at the very bottom

Thanks! I wasn't having any luck finding it myself :-)

> Though there is interest in OpenSSL + upki integration (some details https://github.com/openssl/openssl/discussions/31932#discussioncomment-19159833)

I'm keeping an eye on that (and the [related community discussion](https://openssl-communities.org/d/IRhouLnQ/openssl-integration-with-upki)).

> I think Ubuntu may have moved away from patching openssl and instead patching downstream packages (ex. patching curl).

Yeah, I think the curl folks weren't super keen on this :laughing: In general I sympathize with their perspective and prefer not to see distros getting too creative with their downstream patches vs collaborating with the upstreams. 

> Not sure if you have an opinion either way on what to do about NixOS.

I think davidben's comment about the trickyness of the OpenSSL `X509_STORE_CTX_set_verify_cb` mechanics is worth keeping in mind and I'm hopeful a first party OpenSSL integration by folks more familiar with their APIs could suggest a more reliable integration point. For example I think the approach in this patch would be stomped by any downstream applications calling `X509_STORE_CTX_set_verify_cb` themselves since it's a last-caller-wins type situation and ideally we'd be considering revocation above/beyond whatever the app's verify callback may do. 

I don't know that I have a strong opinion yet, but that's where my thought process is at so far.
