From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5_2: init at 2.2.0
Date: Thu, 29 Jan 2026 16:59:20 +0000
Message-ID: <482818.c3818984679@nixpkgs.nixlore.dev>
In-Reply-To: <482818@nixpkgs.nixlore.dev>
References: <482818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482818#issuecomment-3818984679
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2. enableShared/enableStatic looks a bit more duplicated having both

Yes, I agree. It is unclear to me why we have it, but other packages such as libxml or boost also have this pattern.
There may be edge cases (outside nixpkgs) where you build everything dynamically linked, but some obscure package wants a static library for HDF5 (which would contain PIC code). 
We may remove these switches entirely (and put them back in if someone complains).

> usev110Api and usev114Api mutually exclusive (yes we can build with both enabled but only one take effect), so i would recommend a new buildOption defaultApiVersion

I would rather use an assert here to catch that case. Otherwise, we need to change the default with every minor update. Ideally, there would only be zero of these switches required.
