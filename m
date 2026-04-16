From: "Andreas02-dev" <Andreas02-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docbook_xml*: fix source not found
Date: Thu, 16 Apr 2026 14:44:08 +0000
Message-ID: <477039.c4260973638@nixpkgs.nixlore.dev>
In-Reply-To: <477039@nixpkgs.nixlore.dev>
References: <477039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477039#issuecomment-4260973638
X-GitHub-Login: Andreas02-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, I would expect that this needs backporting to 25.11, I see failures there right now on head of that branch.

Currently running into this issue on my SD. What's needed to decide on backporting?

```
nix log /nix/store/w5cpkahs6ch7gwv9fip2m36hqgwgjcia-catalog.xml.drv

trying https://docbook.org/xml/4.2/catalog.xml
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
^M  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
^M  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries 
Warning: left.
^M  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
^M  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
error: cannot download catalog.xml from any mirror
```

This is from revision `7e495b747b51f95ae15e74377c5ce1fe69c1765f`.
