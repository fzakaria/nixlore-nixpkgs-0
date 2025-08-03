From: "emmertex" <emmertex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.136.0 -> 1.137.3
Date: Sun, 03 Aug 2025 02:01:54 +0000
Message-ID: <430306.c3146911577@nixpkgs.nixlore.dev>
In-Reply-To: <430306@nixpkgs.nixlore.dev>
References: <430306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430306#issuecomment-3146911577
X-GitHub-Login: emmertex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have in one VM not been able to build this since about 1.131, even though once the cache is available it has worked fine.  
It turned out I missed setting the microarchitecture on the machine, and unless at least x86-64-v2 is available, it will not build.  

This is not a bug, but until now, it has never been clear why, but this time vite build specifically told me.  

I went back to 1.135 PR and tested, and no, it is an ambiguous build failure, that works fine after setting the micro-architecture to x64-64-v3.  

Given it is Vite and not immich, this probably does not belong here, but I was wondering if it was possible to do something like `if ! cat /proc/cpuinfo | awk "/cx16/&&/lahf/&&/popcnt/&&/sse4_1/&&/sse4_2/&&/ssse3/" | grep -q .; then echo "microarchitecture must support x86-64-v2 instructions to buils"; fi` as a warning?
