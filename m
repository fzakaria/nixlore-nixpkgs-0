From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfs: 1.0.2 -> 1.0.3
Date: Mon, 21 Sep 2026 22:11:42 +0000
Message-ID: <563801.c5768230688@nixpkgs.nixlore.dev>
In-Reply-To: <563801@nixpkgs.nixlore.dev>
References: <563801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563801#issuecomment-5768230688
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you are actually right:

https://github.com/user-attachments/assets/6bfac0ad-0d48-4e11-a584-bb603f2414cf

I actually can not find any logs that hint to an OOM currently. And because it grows that fast, prometheus only picks the spice up sometimes and not always... the problem is that we are still using debug mode. In the past I also experienced with building the tests parallel but executing them sequentially, but this would require a patch to the nextest hook because when disable paralell testing it also implicitly disables parallel building and that would just take too long...
