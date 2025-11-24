From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 25.2.6 -> 25.3.0
Date: Mon, 24 Nov 2025 10:55:10 +0000
Message-ID: <461866.c3570134240@nixpkgs.nixlore.dev>
In-Reply-To: <461866@nixpkgs.nixlore.dev>
References: <461866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461866#issuecomment-3570134240
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That crash signature is unfortunately very incomplete so it will count every single Mesa crash.

Basically true, except we have some very good clues: Looking at the list of libgalium-25.2.6.so & libgallium-25.2.7.so, I only see a single crash (1 of 147) dereferencing the jemalloc poison address (0xe5e5e5e5e5e5e5e5). Most are null pointer derefs.

Meanwhile in the list of crashes with libgallium-25.3.0.so signature I see 585/632 or 92.6% with the jemalloc poison address (which all the reports of the crash, investigated by 3 distinct people had in common).
