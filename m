From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add support for setting wireless regdom
Date: Mon, 08 Jun 2026 13:15:21 +0000
Message-ID: <528908.c4649352206@nixpkgs.nixlore.dev>
In-Reply-To: <528908@nixpkgs.nixlore.dev>
References: <528908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528908#issuecomment-4649352206
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so all cards should do it.
> not all cards have self-managed regdom. some intel cards do it, the mediatek one i have doesn't.

Essentially all cards must do 802.11d because this is what the FCC regulation requires:

> (a) Device must, by default, operate in a mode that is compliant with the U.S. requirements. 
> (b) Device must use supplemental information such as geo-location data to determine that it is 
>     operating outside the U.S., if necessary, to change its power.  Such supplemental data must be 
>     derived from one or more of the following: 
>       (1) Global Navigation Satellite System (GNSS) sensors in the device, or 
>       (2) Mobile Country Code (MCC), or MCC with a Mobile Network code (MNC), received 
>           from a CMRS9 carrier and received directly by a receiver on the device,10 or 
>       (3) **Country information derived from multiple adjacent access points (for example using 
>           IEEE Std 802.11d provisions) may be permitted on case-by-case basis**, or 
>       (4) Other suitable geo-location data based on IP addresses or other reliable source. 

This doesn't mean that they have to do what Intel does (thankfully, because LAR is very broken), just that they must do so *before* operating on a restricted channel.

>  you need NO-IR to even receive beacon frames.

`NO-IR` stands for "no initiate radiation", you can't transmit on that channel, but of course you can receive the beacon frames! It would be nonsense otherwise.

>  if the frequency is disabled, i can't see the AP at all. I have an AP that transmits on 6Ghz only, I know as a matter of fact I can't see that AP without setting the regdom

There's something strange here and I'm not sure you explanation is right. What is the regdom before manually changing it?
