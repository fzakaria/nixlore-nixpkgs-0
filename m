From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: Apply upstream patch to raise functional2 test timeout
Date: Tue, 30 Jun 2026 12:45:21 +0000
Message-ID: <532989.c4843603155@nixpkgs.nixlore.dev>
In-Reply-To: <532989@nixpkgs.nixlore.dev>
References: <532989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532989#issuecomment-4843603155
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timeouts are here for build performance efficiency. If we align the timeout
on the worst case scenario for some special architecture, when bugs in one
of our dependencies occur and lock up, the build, we will waste resources.
Additionally, timeouts are informative.

I am happy for slow aarch64 to join the PPC group of slow systems but I
don't want x86 timeouts to increase.

--

Ryan Lahfa

Le mar. 30 juin 2026, 14:42, Grimmauld ***@***.***> a écrit :

> *LordGrimmauld* left a comment (NixOS/nixpkgs#532989)
> <https://github.com/NixOS/nixpkgs/pull/532989#issuecomment-4843576403>
>
> Cross-posting my report from matrix into here.
>
> > 80/80 installcheck - lix:functional2 TIMEOUT 300.28s killed by signal 15
> SIGTERM
> Just ran into a test timeout on my shitty overloaded aarch64-linux
> builder. It really did not appreciate building kernel and testing
> functional2 at the same time. [...] I understand why there is a timeout,
> but i am willing to wait longer than just 5min when i tell that
> underpowered box to rebuild itself from source over night.
>
> I don't see much reason to have the longer timeout be platform
> conditional, imo a longer timeout for everything may make sense.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/532989?email_source=notifications&email_token=AACMZREEHKXYMUCLGRY625D5COYTNA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTIOBUGM2TONRUGAZ2M4TFMFZW63VQOJSXM2LFO5PXEZLROVSXG5DFMSSWK5TFNZ2KYZTPN52GK4S7MNWGSY3L#issuecomment-4843576403>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRGNJOJEPGLVI5M7D3L5COYTNAVCNFSNUABDKJSXA33TNF2G64TZHM2DKNBSG4YTMO2JONZXKZJ3GQ3DSMRZHEYDEMBUUF3AE>
> .
> You are receiving this because your review was requested.Message ID:
> ***@***.***>
>
