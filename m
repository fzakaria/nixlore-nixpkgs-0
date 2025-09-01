From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monado: segfault on startup
Date: Mon, 01 Sep 2025 06:15:30 +0000
Message-ID: <439075.c3240989717@nixpkgs.nixlore.dev>
In-Reply-To: <439075@nixpkgs.nixlore.dev>
References: <439075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439075#issuecomment-3240989717
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scrumplex Monado doesn't even directly pull in protobuf at all - the issue happens when libprotobuf gets opened by the dynamic linker since it's a dependency of OpenCV, I think before any Monado code even runs?
