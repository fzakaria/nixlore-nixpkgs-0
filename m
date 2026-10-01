From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox*: set up cpe identifiers, purl urls
Date: Thu, 01 Oct 2026 21:03:18 +0000
Message-ID: <558399.c5940498156@nixpkgs.nixlore.dev>
In-Reply-To: <558399@nixpkgs.nixlore.dev>
References: <558399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558399#issuecomment-5940498156
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Based on the existing CPEs for Firefox I'm seeing on https://cpe.gcve.eu/?vendor_q=mozilla&product_q=firefox&purl_q=&part= that seems fine.
> 
> I'm not too sure about the purlParts. It does not feel inaccurate but I'm asking myself if we should prefer referring the Git repository and tag instead. Maybe @h0nIg has an opinion on this?

@LeSuisse i was on long-term-vacation, sorry for the late reply. To my knowledge, 

```
      purlParts = {
        type = "generic";
        spec = "firefox@${lib.removeSuffix "esr" version}?vcs_url=${lib.escapeURL "https://hg.mozilla.org/mozilla-central"}";
      };
```

this is also reflected here, e.g. https://github.com/anchore/syft/blob/main/syft/pkg/cataloger/binary/classifiers.go#L966. the vcs_url is an optional identifier (if you want to be precise)
