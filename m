From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moonshine: Use upstream service definition
Date: Tue, 03 Nov 2026 14:47:47 +0000
Message-ID: <582705.c6606896872@nixpkgs.nixlore.dev>
In-Reply-To: <582705@nixpkgs.nixlore.dev>
References: <582705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582705#issuecomment-6606896872
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That, _or_ provide a per-user service and stop forcing a system service to behave as a user service. I imagine upstream switched to a system service because of the support burden of telling people how to install all these disparate configuration files, which does not apply to us.
> 
> Does that not require lingering which is IMO no net improvement.

The current module also requires lingering, the improvement is just slightly less scripting. There is a script asserting e.g. dbus is around, hard-coding `/home` and such, all these details fall away when using a user service. Also moves the unit into the user's `.slice`, which is nice for admining reasons. But indeed, the current setup is alright.
